# Admin accounts on Macs

*How IT staff get local admin rights on Macs, and where admin credentials are kept.*

**Decision:** each Mac has two kinds of admin account. IT staff get admin rights on their own 365 account from the **Elevate-MacAdmins.sh** Intune script; all other users are Standard. Every Mac also has a hidden **break-glass** admin account, created by the enrolment profile. Its password is rotated by Intune every 30 days and viewed in **Intune > Devices > macOS > [device] > Passwords and keys**.

## Elevate-MacAdmins.sh

**Intune > Devices > macOS > Scripts > Mac-Admins**. Run as signed-in user: **No**. Frequency: **Every 15 minutes**. Retries: **3**. Assigned to **macOS-Devices**.

Script: [`scripts/elevate-macadmins.sh`](../scripts/elevate-macadmins.sh)

```bash
#!/bin/bash
# Makes the listed accounts local admins - ONLY if they already exist on this Mac.
# Never creates accounts, so it cannot clash with the account created during setup.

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
```

To add or remove an admin, edit the `ADMINS` line (Mac short names, e.g. john.smith), then **Properties > Script settings > Edit**.
