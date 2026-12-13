# File share and printing on Macs

*How Macs get Follow Me printing and the department file share through Intune.*

## Follow Me printing

Macs print to the **Follow_me** queue on the print server over **LPD**. PaperCut matches the Mac username to the AD user.

**Intune > Apps > macOS > Canon UFR II Driver - Follow Me** (macOS app (PKG)):

| Field | Value |
| --- | --- |
| Package | UFRII_LT_LIPS_LX_Installer.pkg, extracted from Canon's DMG **on a Mac** |
| Name | Canon UFR II Driver - Follow Me |
| Detection | `jp.co.canon.CUPSPrinter.Recipe.CNPZUIRAC5840ZU.bundle` only, Ignore app version: Yes |
| Assignment | Required, macOS-Devices |

**Pre-install script** (Rosetta 2 for Apple silicon): [`scripts/canon-preinstall.sh`](../scripts/canon-preinstall.sh)

**Post-install script** (adds the queue): [`scripts/canon-postinstall.sh`](../scripts/canon-postinstall.sh)

## Department file share

On Windows, the share is mapped as a network drive. On Macs, a login item mounts the share; the user signs in once and the keychain remembers the password. A sign-in is needed because Platform SSO only gives the Mac a cloud Kerberos ticket, not one for the on-premises domain.

**What the user does (first login only):**

1. A pop-up appears: *You are attempting to connect to the server "fileserver.corp.example.local"*. Click **Connect**.
2. Choose **Registered User** and enter your password.
3. Tick **Remember this password in my keychain**, then click **Connect**. The share is now available.

The share appears under **Locations** in the Finder sidebar and mounts silently at later logins. Whenever the share needs you to sign in again, the same pop-up appears. Off the office network or VPN, nothing happens.

**Intune > Devices > macOS > Scripts > MacOS FileShare**. Run script as signed-in user: **No**. Hide script notifications: **Yes**. Script frequency: **Every 1 day**. Retries: **3**.

Script: [`scripts/map-file-share.sh`](../scripts/map-file-share.sh)

- The script grants no access: the user's own share permissions apply. No credentials are stored in it.
