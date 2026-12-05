# ZepClient Launcher (DONT FOLLOW THE INSTRUCTIONS TO INSTALL TS)


A clean, original Electron launcher starter for ZepClient.

## What is already implemented

- Fresh yellow / black / cream UI with a duck identity.
- No Lunar/Badlion-style clone layout and no marketing slogan.
- Microsoft sign-in through MSMC.
- Minecraft Java ownership check using Minecraft entitlements.
- **No offline mode and no cracked authentication path.**
- Multiple saved account entries.
- Encrypted-at-rest account save using Electron `safeStorage` when the OS provides it.
- Account switching.
- Minecraft version selector.
- Vanilla Minecraft launch through `minecraft-launcher-core`.
- Launcher update check/download/install flow using `electron-updater`.
- Cosmetics, friends, news and settings UI scaffolding.
- Clear separation between launcher UI and the future ZepClient in-game module.

## 1. Install Node.js

Install a current Node.js LTS release.

Then open a terminal in this folder:

```bat
npm install
npm start
```

## 2. Test Microsoft login

Click **+ Add**.

The Microsoft login window opens. The account must be a real Microsoft account that owns Minecraft Java Edition. The launcher checks Minecraft entitlements before accepting the account.

There is deliberately no "Offline", "Cracked", username-only, or bypass login.

MSMC's Minecraft module exposes an entitlement check and a Minecraft launch token; this project uses those features. See:
https://github.com/Hanro50/MSMC

## 3. Build a Windows installer

```bat
npm run dist
```

The installer will be created in:

```text
release/
```

The first build needs internet access because npm downloads Electron and the launcher dependencies.

## 4. Publishing updates

The launcher uses `electron-updater`.

Before publishing, edit `package.json`:

```json
"publish": [
  {
    "provider": "github",
    "owner": "YOUR_GITHUB_USERNAME",
    "repo": "ZepClient-Launcher",
    "releaseType": "release"
  }
]
```

Replace the owner and repo with your real GitHub repository.

### Release workflow

For example:

```text
0.1.0  ->  first public build
0.1.1  ->  bug fixes
0.2.0  ->  new features
```

When you publish a newer release, installed launchers can:

1. Click **Check for updates**.
2. Detect the new release.
3. Download it.
4. Show **Install update**.
5. Restart into the new version.

For production, code-sign the Windows installer. An unsigned installer can trigger Windows SmartScreen warnings even when the software is legitimate.

## 5. Important: Microsoft / Minecraft ownership

Do not collect Microsoft passwords yourself.

The login window is handled by the Microsoft authentication flow. The launcher receives the authentication result and then asks Minecraft services for the player's Minecraft profile and entitlements.

The project does not implement a password box and does not provide an offline/cracked fallback.

For a production launcher, register your own Microsoft/Azure application and follow Microsoft's current desktop-app authentication configuration. Do not copy someone else's client secret.

Microsoft's current desktop-app guidance:
https://learn.microsoft.com/en-us/entra/identity-platform/scenario-desktop-app-configuration

## 6. Turning this into the full ZepClient

The launcher and the in-game client should be separate layers:

```text
ZepClient/
├─ launcher/
│  ├─ Microsoft auth
│  ├─ account manager
│  ├─ Minecraft installation
│  ├─ version manager
│  └─ automatic updater
│
├─ client/
│  ├─ HUD framework
│  ├─ performance framework
│  ├─ iZepyGPU
│  ├─ Pack Editor
│  ├─ cosmetics
│  ├─ PvP profiles
│  └─ mod menu
│
└─ shared/
   ├─ profiles
   ├─ settings schema
   └─ cosmetics metadata
```

The next major engineering step is the in-game client. For the Pack Editor, use a real resource-pack editor module that writes textures into an isolated pack and triggers Minecraft's resource reload API immediately. For performance, keep iZepyGPU focused on safe rendering/resource optimizations; never add reach, aim assistance, autoclicking, flight, X-ray, or other gameplay advantages.
