#!/bin/bash
# Script: crowdstrike-register-cid.sh
# Purpose: License the CrowdStrike Falcon sensor with the tenant CID
# Run as: root

CID="<CID>"

# Find falconctl (current path first, legacy path as fallback)
if [ -x "/Applications/Falcon.app/Contents/Resources/falconctl" ]; then
    FALCONCTL="/Applications/Falcon.app/Contents/Resources/falconctl"
elif [ -x "/Library/CS/falconctl" ]; then
    FALCONCTL="/Library/CS/falconctl"
else
    echo "falconctl not found - Falcon sensor not installed yet"
    exit 1
fi

# Skip if already licensed
if "$FALCONCTL" stats agent_info 2>/dev/null | grep -qi "agentID"; then
    echo "Sensor already licensed"
    exit 0
fi

# Apply the CID
if "$FALCONCTL" license "$CID"; then
    echo "Sensor licensed successfully"
    exit 0
else
    echo "Licensing failed"
    exit 1
fi
