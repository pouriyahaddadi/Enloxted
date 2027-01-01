# Enloxted Rojo Bootstrap

> **Status: Minimal development scaffold.** This is a source-control and synchronization starting point, not a playable game. No gameplay systems, assets, networking, persistence, or match logic are implemented.

## Prerequisites

- Roblox Studio installed.
- Rokit installed locally.
- Run `rokit install` in the repository root to install the pinned Rojo 7.7.1 toolchain from `rokit.toml`.
- Verify the CLI with `rojo --version`.
- The Rojo Studio plugin installed and enabled.

## Start the project

From the repository root, run:

```powershell
rojo serve
```

Open the Enloxted place in Roblox Studio, open the Rojo plugin, and connect it to the running local server. The plugin should synchronize the mapped source folders into the DataModel.

To create a local place file instead of live-syncing:

```powershell
rojo build -o Enloxted.rbxlx
```

The generated place file is a local build artifact and should not be committed unless the project later adopts an explicit binary-asset workflow.

## Current mapping

| Source path | Roblox destination | Purpose |
|---|---|---|
| `src/ReplicatedStorage/Shared` | `ReplicatedStorage/Shared` | Shared modules safe for client and server |
| `src/ServerScriptService/Server` | `ServerScriptService/Server` | Server-only bootstrap and future services |
| `src/StarterPlayer/StarterPlayerScripts/Client` | `StarterPlayer/StarterPlayerScripts/Client` | Client bootstrap and future presentation/input |

## Current limitations

- The bootstrap scripts intentionally contain no gameplay behavior.
- No place file, map, UI, assets, remote events, or persistence layer is included.
- Rojo synchronization has not been verified from this repository in the owner's Roblox Studio session.
- Do not treat the proposed technical architecture as owner-approved merely because this scaffold exists.

## First verification checklist

- [ ] Run `rojo --version` and record the actual output.
- [ ] Run `rojo serve` from the repository root without errors.
- [ ] Connect the Studio plugin and confirm the three mapped folders appear.
- [ ] Make a harmless source edit and confirm it synchronizes into Studio.
- [ ] Stop the Rojo server and confirm Studio reports disconnection.
- [ ] Record the Studio version, Rojo version, test date, and observed results before calling setup verified.

## One-command local verification (Windows PowerShell)

After installing Rokit and ensuring it is available on PATH, open PowerShell at the repository root and run:

```powershell
.\scripts\verify_rojo.ps1
```

The script installs the repository-pinned tools, checks that Rojo is version 7.7.1, builds the project to a temporary file, and removes that file after a successful build. It does not open Roblox Studio, connect the Rojo plugin, or publish a place. Those checks must still be completed manually using the Studio steps above.
