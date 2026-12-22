#!/usr/bin/env python3
"""Test audit: classifies all tests as UNIT, MOCK, QEMU, HIL, or EXTERNAL.

Scans mobile/test/*.sh (MOCK — simulated hardware) and tests/**/*.py (UNIT —
pure Python unit tests).  Prints counts per label and a labeled listing.
Exits 0 always (informational audit).
"""

import os
import sys

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# Tests that simulate hardware without real device access -> MOCK
MOCK_TESTS = []
# Pure Python unit/property tests -> UNIT
UNIT_TESTS = []
# No QEMU/HIL/EXTERNAL infrastructure exists yet
QEMU_TESTS = []
HIL_TESTS = []
EXTERNAL_TESTS = []

mobile_test_dir = os.path.join(REPO_ROOT, "mobile", "test")
if os.path.isdir(mobile_test_dir):
    for name in sorted(os.listdir(mobile_test_dir)):
        if name.endswith(".sh"):
            MOCK_TESTS.append(os.path.join("mobile/test", name))

tests_dir = os.path.join(REPO_ROOT, "tests")
for dirpath, _dirnames, filenames in os.walk(tests_dir):
    for name in sorted(filenames):
        if name.endswith(".py"):
            rel = os.path.relpath(os.path.join(dirpath, name), REPO_ROOT)
            UNIT_TESTS.append(rel)

def print_section(label, items, color=""):
    print(f"  {label}: {len(items)}")
    for item in items:
        print(f"    - {item}")

print("Test Classification Audit")
print("=" * 40)
print_section("UNIT", UNIT_TESTS)
print_section("MOCK", MOCK_TESTS)
print_section("QEMU", QEMU_TESTS)
print_section("HIL", HIL_TESTS)
print_section("EXTERNAL", EXTERNAL_TESTS)
print("=" * 40)
total = len(UNIT_TESTS) + len(MOCK_TESTS) + len(QEMU_TESTS) + len(HIL_TESTS) + len(EXTERNAL_TESTS)
print(f"Total: {total}  |  Real (UNIT+QEMU): {len(UNIT_TESTS) + len(QEMU_TESTS)}  |  Mock: {len(MOCK_TESTS)}")
sys.exit(0)
