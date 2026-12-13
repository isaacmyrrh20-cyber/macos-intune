# Reallocation and remote support for Macs

*How a Mac is wiped and given to another member of staff, and the status of remote support. Macs are otherwise managed in Intune the same way as Windows devices, under **Intune > Devices > macOS**.*

## Steps

1. Confirm the old user's files are in OneDrive or SharePoint.
2. **Intune > Devices > macOS > [device] > Wipe**. Do **not** use **Retire**: it leaves the Mac unmanaged and does not erase it.
3. The Mac erases and re-enrols automatically through Apple Business Manager. The new user follows [User setup](03-user-setup.md).

## Remote support (Intune Remote Help)

Intune Remote Help is the Mac equivalent of Quick Assist (Windows-only), and the Macs meet its requirements. Setup could not be completed because Remote Help is disabled at tenant level and needs a Remote Help licence, which must be activated (trial or purchase) by a Global or Billing admin. Next step: confirm licence status and seek approval.

## Troubleshooting

| Symptom | Cause | Fix |
| --- | --- | --- |
| Setup reaches **Create a Mac Account** with no **Remote Management** screen | The Mac checked for its enrolment profile too soon after being added | Don't continue. Power the Mac off, wait about 10 minutes, then start setup again |
| Mac gone from Intune, not erased, policies missing | **Retire** was sent instead of Wipe | Erase on the Mac: **System Settings > General > Transfer or Reset > Erase All Content and Settings** |
| Device action stuck at **Pending** | The Mac is unmanaged and can't report back | As above |
