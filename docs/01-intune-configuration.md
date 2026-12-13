# Intune configuration for Microsoft 365 integration

*The group, policies and settings in Intune that make a Mac sign in with the user's Microsoft 365 account.*

## 1. Dynamic device group: macOS-Devices

Every Mac app, policy and script is assigned to this group.

The group is a Security group with membership type **Dynamic Device** (**Entra admin center > Groups > macOS-Devices > Dynamic membership rules**):

```
(device.deviceModel -eq "Mac14,3")
```

To add a new Mac model to the group, edit the rule and add the model identifier.

A Mac only joins the group once it shows as registered in Entra.

## 2. Company Portal

Company Portal is installed on every Mac from Intune (**Intune > Apps > macOS > Company Portal**). Platform SSO depends on it, as it contains the Microsoft SSO extension.

## 3. Platform SSO policy: Entra SSO

**Intune > Devices > macOS > Configuration > Entra SSO** (Settings catalog > Authentication > Extensible Single Sign On).

| Setting | Value |
| --- | --- |
| URLs | https://login.microsoftonline.com, https://login.microsoft.com, https://sts.windows.net |
| Screen Locked Behavior | Do Not Handle |
| **Platform SSO** | |
| Authentication Method | Password |
| Enable Create User At Login | Enabled |
| FileVault Policy | AttemptAuthentication |
| New User Authorization Mode | Standard |
| Token To User Mapping > Account Name | com.apple.PlatformSSO.AccountShortName |
| Token To User Mapping > Full Name | name |
| Use Shared Device Keys | Enabled |
| Registration Token | {{DEVICEREGISTRATION}} |
| Team Identifier | UBF8T346G9 |
| Extension Identifier | com.microsoft.CompanyPortalMac.ssoextension |
| Type | Redirect |

Assigned to **macOS-Devices**.

## 4. Login screen: SSO-Login-Behaviour

Settings catalog > Login > Login Window Behavior, assigned to macOS-Devices:

| Setting | Value |
| --- | --- |
| Show Full Name | True |
| Login Window Text | Login with your M365 email credentials |
| Include Network User | True |

## 5. macOS configuration policies

All macOS configuration policies in **Intune > Devices > macOS > Configuration** used for the Mac setup:

| Policy | Type | Purpose | Details |
| --- | --- | --- | --- |
| Entra SSO | Settings catalog | Platform SSO, 365 login | Section 3 |
| SSO-Login-Behaviour | Settings catalog | Login screen | Section 4 |
| CrowdStrike - System Extension | Settings catalog | Falcon system extension and Full Disk Access | [App deployment](06-app-deployment.md) |
| CrowdStrike - Network Filter | Custom | Falcon network filter | [App deployment](06-app-deployment.md) |
| FortiClient root CA | Trusted certificate | FortiClient certificate | [App deployment](06-app-deployment.md) |
| FortiGate CA | Trusted certificate | FortiClient certificate | [App deployment](06-app-deployment.md) |
| FortiClient EMS server | Trusted certificate | FortiClient certificate | [App deployment](06-app-deployment.md) |

## Verify

On the Mac, in Terminal:

```
app-sso platform -s
sudo profiles show
```

The first shows Platform SSO registered; the second lists the Intune policies.
