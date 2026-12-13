# Preparing a new Mac

*How a Mac is added to Apple Business Manager with Apple Configurator, so it enrols into Intune automatically at setup.*

Macs are sourced directly, so every Mac is added to Apple Business Manager (ABM) by hand with Apple Configurator on an iPhone. This does the job of the Autopilot hardware hash.

## One-time setup

ABM is linked to Intune with an enrolment program token, **MacOS MDM server** (renewed yearly).

**Enrolment profile: Standard MacOS profile** (Intune > Devices > macOS > Enrollment > Enrollment program tokens > MacOS MDM server > Profiles):

| Setting | Value |
| --- | --- |
| User affinity | Enroll with User Affinity |
| Authentication method | Setup Assistant with modern authentication |
| Await final configuration | Yes |
| Locked enrollment | Yes (the management profile cannot be removed from the Mac) |
| Department | Managed by IT team |
| Local admin account | Yes: hidden break-glass admin, password rotated every 30 days |
| Local primary account | Yes: account type Standard, prefilled with `{{partialupn}}` (name) and `{{username}}` (full name), editing restricted |
| Setup Assistant screens shown | Lockdown mode, Wallpaper, Software Update, Additional privacy settings, Software Update completed, Intelligence, OS showcase, App Store (all others hidden) |

## You will need

- An iPhone with the **Apple Configurator** app, Bluetooth on, signed in with the ABM account.
- The iPhone connected to the Wi-Fi network the Mac will use.

## Steps

1. Start the Mac (erase it first if already used). An erased Mac shows **Activate Mac** first: connect to Wi-Fi and click **Next**; it restarts. Stop at the **Select Your Country or Region** screen.
2. On the iPhone, open **Apple Configurator**, sign in with the ABM account, and in its settings set:
   - **Network Configuration:** **Share Wi-Fi** (the Mac uses the network the iPhone is connected to).
   - **Device Management Service Assignment:** **Specific**, then select **MacOS MDM server**.
3. Hold the iPhone near the Mac and scan the animated pattern, or tap **Pair Manually** and enter the 6-digit code.
4. Wait until the Mac shows as added; it is assigned to **MacOS MDM server**.
5. Optional: in **Intune > Devices > macOS > Enrollment > Enrollment program tokens > MacOS MDM server > Devices**, click **Sync** to bring the Mac in straight away (Intune also syncs automatically about every 12 hours), then check it shows with a profile assigned.
6. Once the Mac shows in Intune, wait about 10 minutes, then restart it. Restarting too soon can skip the **Remote Management** screen (see [Troubleshooting](07-reallocation-and-remote-support.md#troubleshooting)).
7. **Office staff:** complete setup steps 1–8 of [User setup](03-user-setup.md) on the office Wi-Fi, confirm the **Remote Management** screen shows the organisation's name, and hand the Mac over at that screen.
8. **Remote staff:** hand the Mac over from the start, with the user instructions.

Apple Configurator gives a **30-day provisional period**, during which the Mac can be released from ABM on the Mac itself; this needs admin rights, which staff do not have. After 30 days it is locked to the organisation's ABM.

**Naming:** rename the device in Intune to the standard convention (e.g. ORG-LT-YY##) after enrolment.

## Verify

- Serial in ABM, assigned to MacOS MDM server
- Mac listed in the Intune token's Devices with a profile
- After setup, Mac appears in macOS-Devices
