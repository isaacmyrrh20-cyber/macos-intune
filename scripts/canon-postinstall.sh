#!/bin/bash
# Adds the Follow Me print queue (LPD to the PaperCut print server).
PPD="/Library/Printers/PPDs/Contents/Resources/CNPZUIRAC5840ZU.ppd.gz"
lpadmin -p Follow_me -D "Follow Me" -E \
  -v "canonoipnetzu://lpdSP/printserver.corp.example.local/Follow_me" \
  -P "$PPD" -o printer-is-shared=false
lpstat -p Follow_me
