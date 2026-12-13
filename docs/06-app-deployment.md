# App deployment on Macs

*How FortiClient, CrowdStrike Falcon and other apps are deployed to Macs silently through Intune.*

Every app is a **macOS app (PKG)** in **Intune > Apps > macOS**, assigned **Required** to **macOS-Devices**.

| App | Supporting policies | Scripts |
| --- | --- | --- |
| Company Portal | None | None |
| FortiClient | 3 trusted certificates | Post-install + 2 EMS registration scripts |
| CrowdStrike Falcon | System Extension, Network Filter | Post-install licensing |
| Canon UFR II Driver - Follow Me | None | Pre- and post-install |

## FortiClient

**App:** the FortiClient PKG. Its **post-install script** registers with EMS: [`scripts/forticlient-postinstall.sh`](../scripts/forticlient-postinstall.sh)

**Certificates:** three Trusted certificate policies in **Devices > macOS > Configuration** (Device channel, macOS-Devices):

| Policy | Certificate |
| --- | --- |
| FortiClient root CA | Fortinet root CA |
| FortiGate CA | FortiGate CA |
| FortiClient EMS server | EMS server certificate |

**Script: FortiClient EMS registration** (Devices > macOS > Scripts). Run as signed-in user: **No**. Frequency: **Not configured**. Retries: **3**. Registers FortiClient with EMS once, waiting for FortiClient to finish installing and skipping Macs already connected. On a fresh Mac this is the script that completed the registration: [`scripts/forticlient-ems-standalone.sh`](../scripts/forticlient-ems-standalone.sh)

**Script: Register-FortiClientEMS** (Devices > macOS > Scripts, run as root, every 15 minutes). Re-registers only if there is no live EMS connection on TCP 8013, and logs to `/Library/Logs/OrgIT/FortiClientEMS.log`: [`scripts/register-forticlient-ems.sh`](../scripts/register-forticlient-ems.sh)

The EMS invitation code is kept in Intune only.

## CrowdStrike Falcon

**Policies**, assigned to macOS-Devices:

- **CrowdStrike - System Extension** (Settings catalog): allows the system extension and Full Disk Access.
- **CrowdStrike - Network Filter** (Custom .mobileconfig).
- Identifiers: Team ID **X9E956P446**, app **com.crowdstrike.falcon.App**, extension **com.crowdstrike.falcon.Agent**.

**App:** FalconSensor (PKG). Its post-install script licenses the sensor: [`scripts/crowdstrike-register-cid.sh`](../scripts/crowdstrike-register-cid.sh)

The CID is kept in Intune only.

Other apps (for example Google Chrome) are deployed the same way: macOS app, Required, macOS-Devices.
