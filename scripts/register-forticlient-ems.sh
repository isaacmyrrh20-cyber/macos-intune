#!/bin/bash
# Re-registers FortiClient with EMS if there is no live connection on TCP 8013.
# Intune: Devices > macOS > Scripts. Run as root. Frequency = Every 15 minutes.
CODE="<INVITATION_CODE>"
EPCTRL="/Library/Application Support/Fortinet/FortiClient/bin/epctrl"
LOG="/Library/Logs/OrgIT/FortiClientEMS.log"
mkdir -p /Library/Logs/OrgIT && touch "$LOG" && chmod 644 "$LOG"
log() { echo "$(date '+%F %T') $*" | tee -a "$LOG"; }

[ -x "$EPCTRL" ] || { log "FortiClient not installed yet - will retry"; exit 1; }
if netstat -an -p tcp | grep -E "\.8013 +ESTABLISHED" >/dev/null; then
    log "Connected to EMS - nothing to do"; exit 0
fi
log "Not connected - registering with EMS"
OUT="$("$EPCTRL" -r "$CODE" 2>&1)"; RC=$?
log "epctrl exit code $RC: $OUT"
sleep 30
if netstat -an -p tcp | grep -E "\.8013 +ESTABLISHED" >/dev/null; then
    log "Registered and connected"; exit 0
else
    log "Still not connected - will retry next run"; exit 1
fi
