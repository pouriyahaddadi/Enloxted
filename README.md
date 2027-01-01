# Enloxted

**Enloxted** is an original Roblox project in early development. The current repository contains the project charter draft, game design and scenario documents, a proposed technical architecture, and a minimal Rojo source scaffold.

> **Current status:** Documentation and project bootstrap only. This repository does not yet contain a playable game or implemented gameplay systems.

## Project documents

- [Project AI rules and charter](PROJECT_AI_RULES.md) — current discovery baseline, owner decisions, proposed requirements, and unresolved questions. It is still awaiting explicit owner confirmation.
- [Game design document](docs/GAME_DESIGN_DOCUMENT.md) — gameplay direction and design requirements.
- [Original game scenario](docs/GAME_SCENARIO.md) — proposed fictional campaign framing and operations.
- [Technical architecture](docs/TECHNICAL_ARCHITECTURE.md) — proposed Roblox client/server structure.
- [Implementation status](docs/IMPLEMENTATION_STATUS.md) — what exists and what remains unverified.
- [Rojo setup](docs/ROJO_SETUP.md) — local development and Studio synchronization instructions.
- [Test plan](docs/TEST_PLAN.md) — repository, local build, Studio smoke-test, and release gates.

## Development setup

The project uses Roblox Studio and Rojo for file-based development.

1. Install Roblox Studio.
2. Install Rokit, then run `rokit install` from the repository root. The pinned project toolchain is declared in `rokit.toml`.
3. Confirm the CLI with `rojo --version`.
4. Run `rojo serve` from the repository root.
5. Open the place in Roblox Studio and connect using the Rojo plugin.

See [docs/ROJO_SETUP.md](docs/ROJO_SETUP.md) for the full setup and verification checklist.

## Repository layout

```text
src/
  ReplicatedStorage/Shared/
  ServerScriptService/Server/
  StarterPlayer/StarterPlayerScripts/Client/
docs/
  GAME_DESIGN_DOCUMENT.md
  GAME_SCENARIO.md
  TECHNICAL_ARCHITECTURE.md
  ROJO_SETUP.md
  IMPLEMENTATION_STATUS.md
default.project.json
rokit.toml
```

## Project principles

- Keep all game writing, maps, layouts, UI, assets, audio, and code original or properly licensed.
- Keep gameplay state, progression, and purchases server-authoritative.
- Treat historical subject matter respectfully and keep Roblox content age-appropriate.
- Keep confirmed owner decisions separate from proposals and TBDs.
- Do not claim that a feature is implemented, tested, or working without recorded evidence.

## Validation

GitHub Actions validates repository documentation, the Rojo project mapping, source-folder presence, and the pinned toolchain declaration. A successful repository check does not replace a local Rojo build or a Roblox Studio synchronization test.

## AI-assisted development

AI agents must read [AGENTS.md](AGENTS.md), the complete [AI_GUIDE.md](AI_GUIDE.md), and [PROJECT_AI_RULES.md](PROJECT_AI_RULES.md) before substantive project work. Owner confirmation remains required for the proposed project baseline.
