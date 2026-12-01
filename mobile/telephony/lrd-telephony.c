/*
 * LibreDroid Cellular Telephony Controller CLI (lrd-telephony)
 * os/telephony/lrd-telephony.c
 */

#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/socket.h>
#include <sys/un.h>
#include "../common/lrd_sock.h"

#define SOCK_NAME "telephony.sock"

static void send_and_print(const char *cmd) {
    if (lrd_send_and_print(SOCK_NAME, "lrd-telephonyd", cmd, 4, 10000) != 0) {
        exit(1);
    }
}

int main(int argc, char **argv) {
    if (argc < 2) {
        printf("Usage: %s <command> [args...]\n", argv[0]);
        printf("Commands:\n");
        printf("  status                - View cellular network & call state\n");
        printf("  signal                - View signal strength (RSRP, bars, tech)\n");
        printf("  call <number>         - Initiate voice call (VoLTE/VoNR)\n");
        printf("  hangup                - End active call\n");
        printf("  call-status           - Check duration and active call info\n");
        printf("  emergency <number>    - Emergency call bypass (911/112/999)\n");
        printf("  sms <number> <text>   - Send SMS message\n");
        printf("  sms-list              - View received/stored SMS messages\n");
        printf("  sim-unlock <pin>      - Unlock SIM card\n");
        printf("  caps                  - Query probed modem capabilities (VoLTE, VoNR, eSIM, data)\n");
        return 1;
    }

    const char *action = argv[1];
    char cmd[2048] = {0};

    if (strcmp(action, "status") == 0 || strcmp(action, "signal") == 0) {
        snprintf(cmd, sizeof(cmd), "status");
    } else if (strcmp(action, "call") == 0) {
        if (argc < 3) { fprintf(stderr, "Error: missing phone number\n"); return 1; }
        snprintf(cmd, sizeof(cmd), "call-dial %s", argv[2]);
    } else if (strcmp(action, "hangup") == 0) {
        snprintf(cmd, sizeof(cmd), "call-hangup");
    } else if (strcmp(action, "call-status") == 0) {
        snprintf(cmd, sizeof(cmd), "call-status");
    } else if (strcmp(action, "emergency") == 0) {
        if (argc < 3) { fprintf(stderr, "Error: missing emergency number\n"); return 1; }
        snprintf(cmd, sizeof(cmd), "emergency-dial %s", argv[2]);
    } else if (strcmp(action, "sms") == 0) {
        if (argc < 4) { fprintf(stderr, "Error: usage: sms <number> <message>\n"); return 1; }
        // Reconstruct message from argv[3...]
        char msg[1024] = {0};
        for (int i = 3; i < argc; i++) {
            strncat(msg, argv[i], sizeof(msg) - strlen(msg) - 2);
            if (i < argc - 1) strncat(msg, " ", sizeof(msg) - strlen(msg) - 1);
        }
        snprintf(cmd, sizeof(cmd), "sms-send %s %s", argv[2], msg);
    } else if (strcmp(action, "sms-list") == 0) {
        snprintf(cmd, sizeof(cmd), "sms-list");
    } else if (strcmp(action, "caps") == 0) {
        snprintf(cmd, sizeof(cmd), "caps");
    } else if (strcmp(action, "sim-unlock") == 0) {
        if (argc < 3) { fprintf(stderr, "Error: missing PIN\n"); return 1; }
        snprintf(cmd, sizeof(cmd), "sim-unlock %s", argv[2]);
    } else {
        snprintf(cmd, sizeof(cmd), "%s", action);
    }

    send_and_print(cmd);
    return 0;
}
