#!/bin/bash
# FortiClient app post-install script: registers FortiClient with EMS.
CODE="<INVITATION_CODE>"
EPCTRL="/Library/Application Support/Fortinet/FortiClient/bin/epctrl"

# Wait up to 2 minutes for FortiClient to finish installing
for i in $(seq 1 24); do
    [ -x "$EPCTRL" ] && break
    sleep 5
done

if [ ! -x "$EPCTRL" ]; then
    echo "epctrl not found - FortiClient not installed"
    exit 1
fi

# Register with EMS
if "$EPCTRL" -r "$CODE"; then
    echo "FortiClient registered with EMS"
    exit 0
else
    echo "EMS registration failed"
    exit 1
fi
