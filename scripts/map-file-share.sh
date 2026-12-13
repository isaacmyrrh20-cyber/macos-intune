#!/bin/bash
# map-file-share.sh - mounts the Department share at each user login.
# User signs in once; macOS remembers the password in their keychain.
# Intune: Devices > macOS > Scripts. Run as signed-in user = No. Frequency = Every 1 day.

DIR="/Library/Application Support/OrgIT"
HELPER="$DIR/map-file-share.sh"
PLIST="/Library/LaunchAgents/com.example.fileshare.plist"

mkdir -p "$DIR"

cat > "$HELPER" <<'HELPER_EOF'
#!/bin/bash
SERVER="fileserver.corp.example.local"
SHARE="Department"
# Wait up to 60 seconds for the office network or VPN
for i in {1..12}; do
    if /usr/bin/nc -z -G 3 "$SERVER" 445 >/dev/null 2>&1; then
        [ -d "/Volumes/$SHARE" ] || /usr/bin/osascript -e "mount volume \"smb://$SERVER/$SHARE\""
        exit 0
    fi
    sleep 5
done
exit 0
HELPER_EOF
chmod 755 "$HELPER"

cat > "$PLIST" <<PLIST_EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key><string>com.example.fileshare</string>
    <key>ProgramArguments</key>
    <array><string>/bin/bash</string><string>$HELPER</string></array>
    <key>RunAtLoad</key><true/>
</dict>
</plist>
PLIST_EOF
chown root:wheel "$PLIST"
chmod 644 "$PLIST"

echo "$(date '+%F %T') File share login item installed"
exit 0
