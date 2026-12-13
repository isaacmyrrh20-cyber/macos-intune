#!/bin/bash
# Script: forticlient-ems-standalone.sh
# Purpose: Register FortiClient with EMS server
# Deployed via: Intune standalone shell script (macOS)
# Run as: root

EPCTRL="/Library/Application Support/Fortinet/FortiClient/bin/epctrl"
CODE="<INVITATION_CODE>"

# Wait up to 2 minutes for FortiClient to be available
for i in $(seq 1 24); do
    [ -x "$EPCTRL" ] && break
    echo "Waiting for FortiClient... attempt $i"
    sleep 5
done

# Check if FortiClient is installed
if [ ! -x "$EPCTRL" ]; then
    echo "epctrl not found - FortiClient not installed"
    exit 1
fi

# Check if already registered with EMS
if "$EPCTRL" -s 2>/dev/null | grep -qi "connected"; then
    echo "FortiClient already registered with EMS"
    exit 0
fi

# Register with EMS
if "$EPCTRL" -r "$CODE"; then
    echo "FortiClient registered with EMS successfully"
    exit 0
else
    echo "EMS registration failed"
    exit 1
fi
