#!/usr/bin/env python3
# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
# SPDX-License-Identifier: Apache-2.0
"""
Tracker Blocklist Compiler, Updater, and Boundary Signature Matcher.

Pure Python 3 standard library implementation supporting:
- Segment-boundary code and DNS label signature matching (zero substring false positives)
- Deterministic domain and nftables blocklist generation from store/data/trackers.json
- Monotonic, schema-validated tracker catalog updates with protected-allowlist checks
"""

from __future__ import annotations

import argparse
import hashlib
import ipaddress
import json
import re
import sys
from pathlib import Path
from typing import Any, Dict, Iterable, List, Optional, Tuple

VALID_CATEGORIES = frozenset({"advertisement", "analytics", "crash_reporting", "profiling"})

# Essential FOSS / infrastructure / OS domains that must never be blocked.
PROTECTED_ALLOWLIST_DOMAINS = frozenset({
    "archive.ubuntu.com",
    "debian.org",
    "f-droid.org",
    "github.com",
    "gitlab.com",
    "kernel.org",
    "mozilla.org",
    "ntp.org",
    "pool.ntp.org",
    "proton.me",
    "protonvpn.com",
    "talos-project.org",
})

_DOMAIN_LABEL_RE = re.compile(r"^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$")
_CODE_SEG_RE = re.compile(r"^[a-zA-Z_][a-zA-Z0-9_$]*$")


def normalize_domain(domain: str) -> str:
    """Normalize a DNS hostname by stripping trailing dot and lowercasing."""
    return domain.strip().rstrip(".").lower()


def validate_domain(domain: str) -> bool:
    """Return True if domain is a valid, non-wildcard FQDN (not an IP literal)."""
    host = normalize_domain(domain)
    if not host or len(host) > 253 or "*" in host:
        return False
    try:
        ipaddress.ip_address(host)
        return False
    except ValueError:
        pass
    labels = host.split(".")
    if len(labels) < 2:
        return False
    return all(_DOMAIN_LABEL_RE.match(lbl) is not None for lbl in labels)


def is_protected_domain(domain: str) -> bool:
    """Return True if domain matches or is a subdomain of a protected allowlist domain."""
    host = normalize_domain(domain)
    if not host:
        return False
    return any(host == safe or host.endswith("." + safe) for safe in PROTECTED_ALLOWLIST_DOMAINS)


def validate_code_signature(sig: str) -> bool:
    """Return True if code_signature is a qualified package prefix (>= 2 segments)."""
    cleaned = sig.strip()
    if not cleaned or "*" in cleaned:
        return False
    parts = cleaned.split(".")
    if len(parts) < 2:
        return False
    return all(_CODE_SEG_RE.match(p) is not None for p in parts)


def parse_version_tuple(version_str: str) -> Tuple[int, ...]:
    """Parse dotted numeric version strings (e.g. '2026.11.20') for monotonic checks."""
    parts = [p for p in version_str.strip().split(".") if p]
    if not parts or not all(p.isdigit() for p in parts):
        raise ValueError(f"Invalid catalog version format: {version_str!r}")
    return tuple(int(p) for p in parts)


def _tracker_sort_key(tid: str) -> Tuple[int, str]:
    return (0, f"{int(tid):09d}") if tid.isdigit() else (1, tid)


def match_tracker_signatures(
    code_refs: Iterable[str],
    network_domains: Iterable[str],
    trackers_db: Dict[str, Any],
) -> List[Dict[str, Any]]:
    """
    Match observed code references and DNS hostnames against tracker signatures.

    Uses strict package-segment and DNS-label boundary matching so benign lookalikes
    (such as 'com.example.adsfree' or 'not-app-measurement.com') never trigger.
    """
    catalog = trackers_db.get("trackers", {})
    norm_code = [c.strip() for c in code_refs if isinstance(c, str) and c.strip()]
    norm_hosts = [normalize_domain(h) for h in network_domains if isinstance(h, str) and h.strip()]

    matches: List[Dict[str, Any]] = []
    for tid in sorted(catalog.keys(), key=_tracker_sort_key):
        entry = catalog[tid]
        code_sig = str(entry.get("code_signature", "")).strip()
        net_sig = normalize_domain(str(entry.get("network_signature", "")))

        matched_via: List[str] = []
        matched_artifacts: List[str] = []

        if code_sig and validate_code_signature(code_sig):
            for ref in norm_code:
                if ref == code_sig or ref.startswith(code_sig + "."):
                    matched_via.append("code_signature")
                    matched_artifacts.append(ref)
                    break

        if net_sig and validate_domain(net_sig) and not is_protected_domain(net_sig):
            for host in norm_hosts:
                if host == net_sig or host.endswith("." + net_sig):
                    matched_via.append("network_signature")
                    matched_artifacts.append(host)
                    break

        if matched_via:
            matches.append({
                "id": str(tid),
                "name": entry.get("name", f"Tracker #{tid}"),
                "category": str(entry.get("category", "unknown")).lower(),
                "matched_via": matched_via,
                "artifacts": matched_artifacts,
            })

    return matches


def validate_tracker_entry(tid: str, entry: Dict[str, Any]) -> None:
    """Validate a single tracker catalog entry, raising ValueError on defects."""
    if not isinstance(entry, dict):
        raise ValueError(f"Tracker {tid!r} entry must be an object")
    for field in ("name", "category", "code_signature", "network_signature"):
        if not str(entry.get(field, "")).strip():
            raise ValueError(f"Tracker {tid!r} missing required field {field!r}")
    category = str(entry["category"]).strip().lower()
    if category not in VALID_CATEGORIES:
        raise ValueError(f"Tracker {tid!r} has invalid category {category!r}")
    code_sig = str(entry["code_signature"]).strip()
    if not validate_code_signature(code_sig):
        raise ValueError(f"Tracker {tid!r} has invalid/overbroad code_signature {code_sig!r}")
    net_sig = str(entry["network_signature"]).strip()
    if not validate_domain(net_sig):
        raise ValueError(f"Tracker {tid!r} has invalid network_signature {net_sig!r}")
    if is_protected_domain(net_sig):
        raise ValueError(
            f"Tracker {tid!r} network_signature {net_sig!r} conflicts with protected allowlist"
        )


def build_blocklist(
    trackers_db: Dict[str, Any],
    extra_domains: Optional[Iterable[str]] = None,
) -> Dict[str, Any]:
    """Build a deterministic tracker domain blocklist and metadata digest."""
    meta = trackers_db.get("_meta", {})
    catalog = trackers_db.get("trackers", {})
    entries_by_domain: Dict[str, Dict[str, str]] = {}

    for tid in sorted(catalog.keys(), key=_tracker_sort_key):
        entry = catalog[tid]
        validate_tracker_entry(str(tid), entry)
        domain = normalize_domain(str(entry["network_signature"]))
        entries_by_domain[domain] = {
            "domain": domain,
            "tracker_id": str(tid),
            "tracker_name": str(entry["name"]),
            "category": str(entry["category"]).lower(),
        }

    for raw in extra_domains or ():
        domain = normalize_domain(str(raw))
        if not validate_domain(domain):
            raise ValueError(f"Invalid extra blocklist domain: {raw!r}")
        if is_protected_domain(domain):
            raise ValueError(f"Extra blocklist domain {domain!r} conflicts with protected allowlist")
        entries_by_domain.setdefault(
            domain,
            {
                "domain": domain,
                "tracker_id": "custom",
                "tracker_name": "Custom Blocklist Rule",
                "category": "profiling",
            },
        )

    domains = sorted(entries_by_domain.keys())
    canonical = "\n".join(domains).encode("utf-8")
    return {
        "catalog_version": str(meta.get("version", "unknown")),
        "domain_count": len(domains),
        "domains": domains,
        "entries": [entries_by_domain[d] for d in domains],
        "sha256": hashlib.sha256(canonical).hexdigest(),
    }


def render_nftables_blocklist(blocklist: Dict[str, Any]) -> str:
    """Render deterministic nftables ruleset header/comments for tracker domains."""
    lines = [
        "# SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors",
        "# SPDX-License-Identifier: GPL-3.0-or-later",
        f"# Generated from tracker catalog v{blocklist['catalog_version']}",
        f"# Domain count: {blocklist['domain_count']} | SHA-256: {blocklist['sha256']}",
        "",
        "table inet talos_tracker_guard {",
        "    # Resolved tracker endpoints populated into dynamic IP sets by lrd-firewalld/unbound:",
        "    set tracker_blocked_v4 {",
        "        type ipv4_addr;",
        "        flags interval;",
        "    }",
        "    set tracker_blocked_v6 {",
        "        type ipv6_addr;",
        "        flags interval;",
        "    }",
        "    chain egress_tracker_drop {",
        "        ip daddr @tracker_blocked_v4 counter drop",
        "        ip6 daddr @tracker_blocked_v6 counter drop",
        "    }",
        "}",
        "",
        "# Blocked tracker domains (enforced at Unbound DoT RPZ / DNS sinkhole):",
    ]
    for entry in blocklist["entries"]:
        lines.append(
            f"# {entry['domain']}  # [{entry['category']}] {entry['tracker_name']} (id={entry['tracker_id']})"
        )
    return "\n".join(lines) + "\n"


def update_tracker_catalog(
    current_db: Dict[str, Any],
    incoming_db: Dict[str, Any],
    allow_downgrade: bool = False,
) -> Tuple[Dict[str, Any], Dict[str, Any]]:
    """
    Validate and merge an incoming tracker catalog update into current_db.

    Rejects schema errors, protected-allowlist collisions, and version downgrades.
    """
    if not isinstance(incoming_db, dict) or not isinstance(incoming_db.get("trackers"), dict):
        raise ValueError("Incoming tracker catalog must contain a 'trackers' object")

    cur_ver_str = str(current_db.get("_meta", {}).get("version", "0.0.0"))
    inc_meta = incoming_db.get("_meta", {})
    inc_ver_str = str(inc_meta.get("version", "")).strip()
    if not inc_ver_str:
        raise ValueError("Incoming tracker catalog missing '_meta.version'")

    cur_ver = parse_version_tuple(cur_ver_str)
    inc_ver = parse_version_tuple(inc_ver_str)
    if inc_ver < cur_ver and not allow_downgrade:
        raise ValueError(
            f"Refusing tracker catalog downgrade from {cur_ver_str} to {inc_ver_str}"
        )

    merged_trackers: Dict[str, Any] = dict(current_db.get("trackers", {}))
    added: List[str] = []
    updated: List[str] = []
    unchanged: List[str] = []

    for raw_tid, entry in incoming_db["trackers"].items():
        tid = str(raw_tid)
        validate_tracker_entry(tid, entry)
        normalized_entry = dict(entry)
        normalized_entry["category"] = str(entry["category"]).strip().lower()
        normalized_entry["code_signature"] = str(entry["code_signature"]).strip()
        normalized_entry["network_signature"] = normalize_domain(str(entry["network_signature"]))

        if tid not in merged_trackers:
            merged_trackers[tid] = normalized_entry
            added.append(tid)
        elif merged_trackers[tid] != normalized_entry:
            merged_trackers[tid] = normalized_entry
            updated.append(tid)
        else:
            unchanged.append(tid)

    ordered_trackers = {
        tid: merged_trackers[tid] for tid in sorted(merged_trackers.keys(), key=_tracker_sort_key)
    }
    merged_meta = dict(current_db.get("_meta", {}))
    merged_meta.update(inc_meta)
    merged_meta["version"] = inc_ver_str

    result_db = {
        "_meta": merged_meta,
        "trackers": ordered_trackers,
    }
    summary = {
        "previous_version": cur_ver_str,
        "new_version": inc_ver_str,
        "added": sorted(added, key=_tracker_sort_key),
        "updated": sorted(updated, key=_tracker_sort_key),
        "unchanged_count": len(unchanged),
        "total_trackers": len(ordered_trackers),
    }
    return result_db, summary


def main(argv: Optional[List[str]] = None) -> int:
    parser = argparse.ArgumentParser(description="TALOS Tracker Blocklist Compiler & Updater")
    parser.add_argument("--trackers", default="store/data/trackers.json", help="Tracker catalog JSON")
    parser.add_argument("--update", help="Incoming tracker catalog update JSON to validate and merge")
    parser.add_argument("--output", help="Output path for updated tracker catalog JSON")
    parser.add_argument("--export-domains", help="Write sorted blocked domain list")
    parser.add_argument("--export-nft", help="Write nftables/RPZ tracker blocklist")
    parser.add_argument("--allow-downgrade", action="store_true", help="Permit older catalog versions")
    parser.add_argument("--dry-run", action="store_true", help="Validate without writing files")
    args = parser.parse_args(argv)

    trackers_path = Path(args.trackers)
    if not trackers_path.is_file():
        print(f"Error: tracker catalog not found: {trackers_path}", file=sys.stderr)
        return 1

    current_db = json.loads(trackers_path.read_text(encoding="utf-8"))
    summary: Optional[Dict[str, Any]] = None

    if args.update:
        incoming_path = Path(args.update)
        incoming_db = json.loads(incoming_path.read_text(encoding="utf-8"))
        current_db, summary = update_tracker_catalog(
            current_db, incoming_db, allow_downgrade=args.allow_downgrade
        )
        if not args.dry_run and args.output:
            out_path = Path(args.output)
            out_path.parent.mkdir(parents=True, exist_ok=True)
            out_path.write_text(json.dumps(current_db, indent=2) + "\n", encoding="utf-8")

    blocklist = build_blocklist(current_db)
    if not args.dry_run and args.export_domains:
        dom_path = Path(args.export_domains)
        dom_path.parent.mkdir(parents=True, exist_ok=True)
        dom_path.write_text("\n".join(blocklist["domains"]) + "\n", encoding="utf-8")

    if not args.dry_run and args.export_nft:
        nft_path = Path(args.export_nft)
        nft_path.parent.mkdir(parents=True, exist_ok=True)
        nft_path.write_text(render_nftables_blocklist(blocklist), encoding="utf-8")

    output = {
        "catalog_version": blocklist["catalog_version"],
        "domain_count": blocklist["domain_count"],
        "sha256": blocklist["sha256"],
    }
    if summary is not None:
        output["update_summary"] = summary
    print(json.dumps(output, indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
