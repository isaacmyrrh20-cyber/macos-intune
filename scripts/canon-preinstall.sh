#!/bin/bash
# Installs Rosetta 2 on Apple silicon Macs (required by the Canon driver).
if [ "$(uname -m)" = "arm64" ] && ! arch -x86_64 /usr/bin/true >/dev/null 2>&1; then
    /usr/sbin/softwareupdate --install-rosetta --agree-to-license || exit 1
fi
exit 0
