/*
 * SPDX-FileCopyrightText: 2026 TALOS / LibreMobile OS Contributors
 * SPDX-License-Identifier: GPL-3.0-or-later
 *
 * Shared UNIX domain socket and runtime state directory helpers.
 * Socket resolution order:
 *   1. $LRD_RUN_DIR/<sock_name> (when set and non-empty)
 *   2. /run/libredroid/<sock_name>
 *   3. /tmp/libredroid/<sock_name>
 *   4. /data/local/tmp/libredroid/<sock_name>
 *   5. @libredroid/<sock_name> (Linux abstract UNIX socket fallback for SELinux Enforcing shells)
 */

#ifndef LRD_SOCK_H
#define LRD_SOCK_H

#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdarg.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/un.h>
#include <sys/wait.h>
#include <unistd.h>

static inline size_t lrd_collect_run_dirs(const char *dirs[4]) {
    size_t count = 0;
    const char *env_dir = getenv("LRD_RUN_DIR");
    if (env_dir && env_dir[0] != '\0') {
        dirs[count++] = env_dir;
    }
    dirs[count++] = "/run/libredroid";
    dirs[count++] = "/tmp/libredroid";
    dirs[count++] = "/data/local/tmp/libredroid";
    return count;
}

static inline void lrd_unlink_unix_socket(const char *sock_path) {
    if (sock_path && sock_path[0] != '\0' && sock_path[0] != '@') {
        unlink(sock_path);
    }
}

static inline int lrd_bind_unix_socket(
    const char *sock_name,
    mode_t dir_mode,
    mode_t sock_mode,
    char *out_sock_path,
    size_t sock_path_sz,
    char *out_state_dir,
    size_t state_dir_sz
) {
    const char *dirs[4];
    size_t count = lrd_collect_run_dirs(dirs);

    for (size_t i = 0; i < count; i++) {
        const char *dir = dirs[i];
        if (mkdir(dir, dir_mode) != 0 && errno != EEXIST) {
            continue;
        }

        struct sockaddr_un addr;
        memset(&addr, 0, sizeof(addr));
        addr.sun_family = AF_UNIX;

        int n = snprintf(addr.sun_path, sizeof(addr.sun_path), "%s/%s", dir, sock_name);
        if (n < 0 || (size_t)n >= sizeof(addr.sun_path)) {
            continue;
        }

        int sfd = socket(AF_UNIX, SOCK_STREAM, 0);
        if (sfd < 0) {
            continue;
        }

        unlink(addr.sun_path);
        if (bind(sfd, (struct sockaddr *)&addr, sizeof(addr)) == 0) {
            chmod(addr.sun_path, sock_mode);
            if (out_sock_path && sock_path_sz > 0) {
                snprintf(out_sock_path, sock_path_sz, "%s", addr.sun_path);
            }
            if (out_state_dir && state_dir_sz > 0) {
                snprintf(out_state_dir, state_dir_sz, "%s", dir);
            }
            return sfd;
        }
        close(sfd);
    }

    /* Abstract UNIX namespace fallback: @libredroid/<sock_name> */
    {
        struct sockaddr_un addr;
        memset(&addr, 0, sizeof(addr));
        addr.sun_family = AF_UNIX;
        addr.sun_path[0] = '\0';
        int n = snprintf(addr.sun_path + 1, sizeof(addr.sun_path) - 1, "libredroid/%s", sock_name);
        if (n > 0 && (size_t)n < sizeof(addr.sun_path) - 1) {
            int sfd = socket(AF_UNIX, SOCK_STREAM, 0);
            if (sfd >= 0) {
                socklen_t len = (socklen_t)(offsetof(struct sockaddr_un, sun_path) + 1 + (size_t)n);
                if (bind(sfd, (struct sockaddr *)&addr, len) == 0) {
                    if (out_sock_path && sock_path_sz > 0) {
                        snprintf(out_sock_path, sock_path_sz, "@libredroid/%s", sock_name);
                    }
                    if (out_state_dir && state_dir_sz > 0) {
                        snprintf(out_state_dir, state_dir_sz, "/data/local/tmp/libredroid");
                    }
                    return sfd;
                }
                close(sfd);
            }
        }
    }

    return -1;
}

static inline int lrd_connect_unix_socket(
    const char *sock_name,
    int retries,
    unsigned int retry_usec
) {
    const char *dirs[4];
    size_t count = lrd_collect_run_dirs(dirs);

    for (int attempt = 0; attempt <= retries; attempt++) {
        for (size_t i = 0; i < count; i++) {
            const char *dir = dirs[i];
            struct sockaddr_un addr;
            memset(&addr, 0, sizeof(addr));
            addr.sun_family = AF_UNIX;

            int n = snprintf(addr.sun_path, sizeof(addr.sun_path), "%s/%s", dir, sock_name);
            if (n < 0 || (size_t)n >= sizeof(addr.sun_path)) {
                continue;
            }

            int fd = socket(AF_UNIX, SOCK_STREAM, 0);
            if (fd < 0) {
                continue;
            }

            if (connect(fd, (struct sockaddr *)&addr, sizeof(addr)) == 0) {
                return fd;
            }
            close(fd);
        }

        /* Try abstract UNIX socket fallback: @libredroid/<sock_name> */
        {
            struct sockaddr_un addr;
            memset(&addr, 0, sizeof(addr));
            addr.sun_family = AF_UNIX;
            addr.sun_path[0] = '\0';
            int n = snprintf(addr.sun_path + 1, sizeof(addr.sun_path) - 1, "libredroid/%s", sock_name);
            if (n > 0 && (size_t)n < sizeof(addr.sun_path) - 1) {
                int fd = socket(AF_UNIX, SOCK_STREAM, 0);
                if (fd >= 0) {
                    socklen_t len = (socklen_t)(offsetof(struct sockaddr_un, sun_path) + 1 + (size_t)n);
                    if (connect(fd, (struct sockaddr *)&addr, len) == 0) {
                        return fd;
                    }
                    close(fd);
                }
            }
        }

        if (attempt < retries && retry_usec > 0) {
            usleep(retry_usec);
        }
    }

    return -1;
}

static inline int lrd_resolve_state_path(
    const char *filename,
    mode_t dir_mode,
    char *out_path,
    size_t out_path_sz
) {
    const char *dirs[4];
    size_t count = lrd_collect_run_dirs(dirs);

    for (size_t i = 0; i < count; i++) {
        const char *dir = dirs[i];
        if (mkdir(dir, dir_mode) != 0 && errno != EEXIST) {
            continue;
        }
        if (access(dir, W_OK | X_OK) != 0) {
            continue;
        }
        int n = snprintf(out_path, out_path_sz, "%s/%s", dir, filename);
        if (n >= 0 && (size_t)n < out_path_sz) {
            return 0;
        }
    }

    return -1;
}

static inline FILE *lrd_open_state_file(
    const char *filename,
    const char *mode,
    mode_t dir_mode,
    char *out_path,
    size_t out_path_sz
) {
    char candidate[256];
    if (lrd_resolve_state_path(filename, dir_mode, candidate, sizeof(candidate)) != 0) {
        return NULL;
    }
    FILE *f = fopen(candidate, mode);
    if (f && out_path && out_path_sz > 0) {
        snprintf(out_path, out_path_sz, "%s", candidate);
    }
    return f;
}

static inline int lrd_send_and_print(
    const char *sock_name,
    const char *daemon_name,
    const char *cmd,
    int retries,
    unsigned int retry_usec
) {
    signal(SIGPIPE, SIG_IGN);

    int fd = lrd_connect_unix_socket(sock_name, retries, retry_usec);
    if (fd < 0) {
        fprintf(stderr, "Error: Could not connect to %s daemon (%s)\n", daemon_name, sock_name);
        return -1;
    }

    char msg[2100];
    int msg_len = snprintf(msg, sizeof(msg), "%s\n", cmd);
    if (msg_len < 0 || (size_t)msg_len >= sizeof(msg)) {
        fprintf(stderr, "Error: command too long\n");
        close(fd);
        return -1;
    }

    size_t sent = 0;
    while (sent < (size_t)msg_len) {
        ssize_t w = write(fd, msg + sent, (size_t)msg_len - sent);
        if (w <= 0) {
            perror("write");
            close(fd);
            return -1;
        }
        sent += (size_t)w;
    }

    char buf[4096];
    ssize_t n;
    while ((n = read(fd, buf, sizeof(buf) - 1)) > 0) {
        buf[n] = '\0';
        printf("%s", buf);
    }
    close(fd);
    return 0;
}

__attribute__((format(printf, 5, 6)))
static inline int lrd_appendf(
    char *buf,
    size_t cap,
    size_t *pos,
    size_t reserve_tail,
    const char *fmt,
    ...
) {
    if (!buf || !pos || *pos >= cap || cap - *pos <= reserve_tail) {
        return 0;
    }
    size_t avail = cap - *pos - reserve_tail;
    va_list ap;
    va_start(ap, fmt);
    int n = vsnprintf(buf + *pos, avail, fmt, ap);
    va_end(ap);
    if (n < 0 || (size_t)n >= avail) {
        buf[*pos] = '\0';
        return 0;
    }
    *pos += (size_t)n;
    return 1;
}

static inline int lrd_exec_quiet(char *const argv[], int detach) {
    pid_t pid = fork();
    if (pid < 0) {
        return -1;
    }
    if (pid == 0) {
        if (detach) {
            pid_t grand = fork();
            if (grand < 0) {
                _exit(127);
            }
            if (grand > 0) {
                _exit(0);
            }
        }
        int devnull = open("/dev/null", O_RDWR);
        if (devnull >= 0) {
            dup2(devnull, STDIN_FILENO);
            dup2(devnull, STDOUT_FILENO);
            dup2(devnull, STDERR_FILENO);
            if (devnull > STDERR_FILENO) {
                close(devnull);
            }
        }
        execvp(argv[0], argv);
        _exit(127);
    }
    int status = 0;
    while (waitpid(pid, &status, 0) < 0 && errno == EINTR) {
    }
    return WIFEXITED(status) ? WEXITSTATUS(status) : -1;
}

#endif /* LRD_SOCK_H */
