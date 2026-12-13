# macOS Management with Microsoft Intune

A documented, end-to-end implementation of company Mac management using **Apple Business Manager** and **Microsoft Intune**, giving Macs a similar experience to Windows Autopilot: the user signs in with their Microsoft 365 account and the Mac configures itself with security, VPN, printing and file-share settings, while IT manages it remotely.

> Internal names (servers, groups, certificates, organisation) have been replaced with generic placeholders. Secrets (invitation codes, CIDs, passwords) are never included.

## Solution summary

| Area | Implementation | Details |
| --- | --- | --- |
| Enrolment | Apple Business Manager (devices added with Apple Configurator) and Automated Device Enrollment into Intune | [Preparing a new Mac](docs/02-preparing-a-new-mac.md) |
| Identity | Company Portal and Platform SSO; the Microsoft 365 account is the Mac login | [Intune configuration](docs/01-intune-configuration.md) |
| Security and VPN | CrowdStrike Falcon and FortiClient deployed silently from Intune | [App deployment](docs/06-app-deployment.md) |
| Printing | Follow Me printing over LPD to a PaperCut print server; driver deployed from Intune | [File share and printing](docs/05-file-share-and-printing.md) |
| File share | Department share mounted at login by an Intune script | [File share and printing](docs/05-file-share-and-printing.md) |
| Admin rights | Standard users by default; IT admin rights granted by an Intune script; Intune-managed break-glass account | [Admin accounts](docs/04-admin-accounts.md) |
| Lifecycle | Wipe and automatic re-enrolment for reallocation; remote support status | [Reallocation and remote support](docs/07-reallocation-and-remote-support.md) |

## End-user experience

1. Activate the Mac on Wi-Fi, restart, choose language and region, and set it up as a new Mac.
2. At **Remote Management**, click **Enrol**.
3. Sign in with the email address and password, and wait for enrolment to complete.
4. Create the Mac account: the name is filled in; type the email password and confirm it.
5. Confirm the time zone and continue to the desktop.
6. Allow the apps that ask to run; all software installs automatically within about 20 minutes.
7. Complete the **Platform Single Sign-on Registration** from the notification.
8. Open **Company Portal**, select your account and click **Continue**.
9. At later logins, sign in with the full email address and password.
10. On the office network, sign in once to the department share and tick **Remember this password in my keychain**.
11. Print to **Follow Me** and release the job at any printer with the PaperCut PIN or card.

Full steps: [User setup on a new Mac](docs/03-user-setup.md).

## Repository structure

```
docs/
  01-intune-configuration.md
  02-preparing-a-new-mac.md
  03-user-setup.md
  04-admin-accounts.md
  05-file-share-and-printing.md
  06-app-deployment.md
  07-reallocation-and-remote-support.md
scripts/
  elevate-macadmins.sh            Grants local admin to listed IT accounts
  map-file-share.sh               Installs a login item that mounts the department share
  canon-preinstall.sh             Installs Rosetta 2 before the printer driver
  canon-postinstall.sh            Adds the Follow Me print queue
  forticlient-postinstall.sh      Registers FortiClient with EMS after install
  forticlient-ems-standalone.sh   One-time EMS registration (waits for FortiClient)
  register-forticlient-ems.sh     Re-registers with EMS every 15 minutes if disconnected
  crowdstrike-register-cid.sh     Licenses the Falcon sensor
```

## Maintenance

Renew annually in **Intune admin center > Devices > macOS > Enrollment**; if either lapses, enrolment and management stop:

| Item | Renewal |
| --- | --- |
| Apple MDM Push Certificate | Renew with the **same** Apple ID |
| Enrollment program token | Download a new token from Apple Business Manager and upload to Intune |

## Validation

The full process was validated end to end on a freshly erased Mac: Apple Configurator enrolment, Setup Assistant, Platform SSO registration, Company Portal SSO sign-in and compliance, app and policy delivery, file share, printing and admin rights.

## Technologies

Microsoft Intune · Microsoft Entra ID · Platform SSO · Apple Business Manager · Apple Configurator · Automated Device Enrollment · CrowdStrike Falcon · FortiClient EMS · PaperCut · macOS shell scripting
