# Enloxted — Project AI Rules and Product Charter

> **Status: Proposed draft — not owner-confirmed.** This document records the current discovery baseline. Unknown details are explicitly marked TBD. It is not approval to implement features or release the game.

## Document control

| Field | Value |
|---|---|
| Project | Enloxted |
| Product platform | Roblox |
| Project owner / decision authority | Repository owner |
| Status | Proposed, awaiting owner confirmation |
| Revision | 0.1 |
| Canonical scenario document | [docs/GAME_SCENARIO.md](docs/GAME_SCENARIO.md) — proposed draft |

## 1. Vision and purpose

Enloxted is an original Roblox World War II squad-based team action game. Its broad genre inspiration is historical squad combat games, including Enlisted, while its narrative, mission writing, maps, layouts, progression balance, user interface, assets, code, audio, and presentation must be independently created.

The intended experience is accessible to younger Roblox players while offering teamwork, class roles, squad management, historical atmosphere, and readable tactical objectives.

## 2. Confirmed discovery decisions

The following points were directly specified by the owner in conversation:

| ID | Decision | Status |
|---|---|---|
| D-001 | The project is a Roblox game named Enloxted. | Confirmed |
| D-002 | The game is inspired by the broad squad-based WWII gameplay genre and Enlisted. | Confirmed |
| D-003 | The four playable factions are the United States, Germany, Soviet Union, and Japan. | Confirmed |
| D-004 | Each faction has a separate historically grounded weapon selection appropriate to its WWII-era forces. | Confirmed |
| D-005 | Players command a squad and can switch control between living squad members. | Confirmed |
| D-006 | When the controlled soldier is eliminated, the player can take control of another available squad member, following the broad flow described by the owner as similar to Enlisted. | Confirmed |
| D-007 | Squad size varies by squad type rather than using one fixed size. | Confirmed |
| D-008 | The game should include the main soldier class categories familiar from squad-based WWII games; the final class list is TBD. | Confirmed at category level |
| D-009 | A player earns 10 in-game coins for an elimination. | Confirmed |
| D-010 | Completing map objectives also awards in-game coins. | Confirmed |
| D-011 | Earned coins are used to purchase weapons, not clothing. | Confirmed |
| D-012 | The owner wants paid offerings broadly inspired by the kinds of purchases in Enlisted, excluding clothing. Exact products and pricing remain TBD. | Direction confirmed; details TBD |

## 3. Product scope

### In scope for the initial design

- Four historically grounded WWII factions.
- Squad-based matches and controllable squad members.
- Distinct soldier roles/classes.
- Faction-specific historical weapon catalogues.
- Objective-based team gameplay.
- In-game coin progression: 10 coins per elimination plus objective rewards.
- Weapon purchases using earned coins.
- Paid offerings to be designed separately, with clear disclosure and fair access.
- Original campaign framing, mission stories, maps, names, UI, audio, and visual identity.

### Not yet decided

- Exact historical theatres, dates, battles, and campaign chronology.
- Whether maps depict real locations or fictional locations inspired by documented theatres.
- Match modes, team sizes, match duration, respawn rules, and victory conditions.
- Exact squad roster sizes and class roster.
- Final weapon catalogue and unlock costs.
- Coin rewards for each objective type.
- Paid product catalogue, prices, and progression effects.
- Target devices, accessibility requirements, server limits, and performance targets.
- Voice/chat policy, moderation, data collection, retention, and privacy settings.
- Release schedule, testing plan, and support process.

## 4. Originality and intellectual-property rules

1. Use Enlisted only as a high-level genre and feature reference.
2. Do not copy or closely recreate Enlisted's written story, dialogue, mission text, map geometry, mission layouts, UI screens, icons, artwork, models, animations, sounds, code, branding, or distinctive presentation.
3. Create original fictional operations and characters. Historical facts, dates, countries, and public-domain historical context may inform the setting, but the game's expression and presentation must be original.
4. Do not use Enlisted branding, logos, or wording that implies affiliation or endorsement.
5. Keep a provenance record for third-party assets, fonts, audio, plugins, and code. Use only assets with compatible licenses or original assets.
6. If an asset's rights or license are unclear, do not include it until verified.

## 5. Historical and audience principles

- Treat WWII history respectfully and avoid glorifying real-world atrocities or extremist ideologies.
- Keep the experience age-appropriate for Roblox: no graphic gore, explicit injury detail, hateful propaganda, or recruitment-style extremist imagery.
- Factions are gameplay teams, not endorsements of historical regimes or ideologies.
- Historical weapons are represented as game items only; do not turn design documentation into real-world weapon construction or operational instructions.
- Prefer readable objectives, clear onboarding, accessible controls, and fair matchmaking.

## 6. Progression and monetization principles

### Earned progression

- Elimination reward: 10 coins.
- Objective completion: additional coins; exact values TBD.
- Coins purchase weapons.
- Coins do not purchase clothing or outfit cosmetics under the current owner direction.

### Paid offerings

The owner requested paid offerings inspired by Enlisted's broad monetization categories, excluding clothing. The exact products are not yet approved.

Proposed guardrails:
- No gambling, loot boxes, randomized paid rewards, or deceptive purchase prompts.
- Clearly disclose price and what a purchase grants.
- Avoid pay-to-win advantages; paid content should not make free players competitively helpless.
- Keep core match participation and essential gameplay available without payment.
- Do not use pressure tactics aimed at children.

These are proposed product safeguards and must be reviewed as part of the monetization design.

## 7. Functional requirements — initial draft

| ID | Requirement | Acceptance direction | Status |
|---|---|---|---|
| FR-001 | Players choose one of four factions. | Faction identity and permitted equipment are consistent throughout a match. | Proposed |
| FR-002 | Players deploy with a squad. | Squad roster is visible and follows the selected squad type. | Proposed |
| FR-003 | Players can switch control to an available living squad member. | Switching is reliable and does not create duplicate controlled characters. | Proposed |
| FR-004 | If the current soldier is eliminated, the player may continue as another available squad member. | Flow follows the agreed squad-continuation concept. | Proposed |
| FR-005 | Each faction has its own historically grounded weapon catalogue. | Weapons are restricted to appropriate faction catalogues unless a documented historical exception exists. | Proposed |
| FR-006 | Players earn 10 coins for an elimination. | The reward is granted once per valid credited elimination. | Proposed |
| FR-007 | Players earn coins for completing map objectives. | Reward values and anti-exploit validation are defined before implementation. | Proposed |
| FR-008 | Earned coins can purchase weapons. | Purchases validate balance and unlock eligibility server-side. | Proposed |
| FR-009 | Soldier classes provide distinct squad roles. | Final class list and role boundaries are documented before implementation. | Proposed |

## 8. Technology and delivery

- Roblox is the confirmed target platform.
- Roblox Studio is the intended authoring environment.
- Roblox Studio is the intended authoring environment.
- Rojo 7.7.1 is the version previously reported in the owner's local setup. The initial project scaffold uses Rojo configuration, but local build and Studio synchronization still require verification.
- The current scaffold and setup instructions are documented in [docs/ROJO_SETUP.md](docs/ROJO_SETUP.md) and [docs/IMPLEMENTATION_STATUS.md](docs/IMPLEMENTATION_STATUS.md).
- The client/server architecture in [docs/TECHNICAL_ARCHITECTURE.md](docs/TECHNICAL_ARCHITECTURE.md) remains a proposal pending owner confirmation.
- No production gameplay code, game systems, assets, or deployment pipeline are approved by this draft.
- Networking details, persistence, anti-cheat, testing, moderation, and release processes remain TBD.

## 9. Canonical project documents and decision-recording rule

The following documents are part of the current project record. Their status must remain explicit:

- [Game scenario](docs/GAME_SCENARIO.md) — proposed creative draft.
- [Game design document](docs/GAME_DESIGN_DOCUMENT.md) — initial design draft.
- [Technical architecture](docs/TECHNICAL_ARCHITECTURE.md) — initial architecture proposal.
- [Rojo setup](docs/ROJO_SETUP.md) — minimal source synchronization scaffold and local verification steps.
- [Implementation status](docs/IMPLEMENTATION_STATUS.md) — current repository and verification status.



1. Every material decision explicitly agreed with the owner must be recorded in the appropriate canonical project document.
2. Record the decision, status, date, rationale, and affected requirements. Keep proposals separate from confirmed decisions.
3. Do not silently change, remove, or reinterpret an owner-confirmed decision.
4. If a new request conflicts with an existing confirmed decision, identify the conflict and obtain the owner's explicit direction before changing the canonical record.
5. Keep this charter and the scenario/design documents synchronized. This rule does not override higher-priority safety, legal, platform, or security requirements.
6. Written repository instructions guide AI agents but do not technically force an external AI service to comply unless an enforcement mechanism is configured and verified.

## 10. Verification and Definition of Done

A feature is not complete merely because code has been written. Before a feature is called done, define and verify its acceptance criteria, including where relevant:

- Server-authoritative rewards, purchases, and progression.
- Squad switching and elimination edge cases.
- Faction equipment restrictions.
- Multiplayer replication and exploit resistance.
- Performance on supported Roblox devices.
- Age-appropriate content and moderation.
- Asset licensing and provenance.
- Regression tests and recorded test evidence.

Exact test tools and numeric performance targets are TBD.

## 11. Open questions and explicit TBDs

| ID | Open item | Why it matters |
|---|---|---|
| Q-001 | Target devices and minimum performance baseline | Determines controls, rendering, and optimization |
| Q-002 | Initial match mode and victory conditions | Defines the core gameplay loop |
| Q-003 | Historical theatres and campaign structure | Needed for the original scenario |
| Q-004 | Final classes and squad roster sizes | Needed for squad and progression design |
| Q-005 | Exact weapon list and coin prices | Needed for balance and progression |
| Q-006 | Objective reward amounts | Needed for economy balance |
| Q-007 | Paid products and their gameplay impact | Needed for fair monetization |
| Q-008 | Data persistence, privacy, chat, and moderation approach | Needed for safe Roblox operations |
| Q-009 | Final architecture, testing, and release process | Needed before implementation |

## 12. Owner confirmation

- [ ] Owner reviewed the confirmed decisions and proposed requirements.
- [ ] Owner accepts the scope, assumptions, and non-goals.
- [ ] Owner reviewed the originality, historical, and audience safeguards.
- [ ] Owner confirms this as revision 0.1 of the canonical project charter.
- **Status:** Awaiting explicit owner confirmation.

Until confirmed, this document is a discovery draft. Scenario planning and implementation must not treat proposed requirements as approved.
