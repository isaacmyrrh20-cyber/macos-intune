#!/bin/bash
# Makes the listed accounts local admins - ONLY if they already exist on this Mac.
# Never creates accounts, so it cannot clash with the account created during setup.
# Intune: Devices > macOS > Scripts. Run as signed-in user = No. Frequency = Every 15 minutes.

ADMINS="john.smith jane.doe"

for U in $ADMINS; do
    if ! id "$U" >/dev/null 2>&1; then
        echo "$(date '+%F %T') $U not on this Mac - skipped"
    elif dseditgroup -o checkmember -m "$U" admin | grep -q "^yes"; then
        echo "$(date '+%F %T') $U already admin"
    else
        dseditgroup -o edit -a "$U" -t user admin && echo "$(date '+%F %T') $U made admin"
    fi
done
exit 0
