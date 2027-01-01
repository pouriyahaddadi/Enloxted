# ENLOXTED — Game Design Document

> **Status:** Initial design draft. This document turns the current owner-confirmed direction into a practical Roblox game plan. Open values are marked TBD and must not be treated as approved specifications.

## 1. Product summary

**Name:** Enloxted  
**Platform:** Roblox  
**Genre:** Squad-based World War II team action  
**Design reference:** The broad squad-command, class, faction-progression, and objective-match conventions of the historical squad-combat genre. Enlisted may be used as a high-level reference only.

Enloxted aims to deliver a familiar, readable squad-based WWII experience while building its own maps, operations, interface, writing, art, audio, progression balance, and implementation. The game should be approachable for Roblox players without removing the importance of squad cooperation and objective play.

## 2. Design pillars

1. **Squad continuity:** A player commands a squad and can take control of another available squad member.
2. **Faction identity:** The United States, Germany, Soviet Union, and Japan have separate historically grounded equipment catalogues.
3. **Objective-first matches:** Capturing, defending, and completing objectives matter alongside eliminations.
4. **Readable tactical play:** Roles and objectives are clear, and combat presentation remains non-graphic.
5. **Fair progression:** Players earn coins through play; paid options must be transparent and must not make free players competitively helpless.
6. **Original expression:** All maps, mission layouts, text, interface, assets, audio, and code are independently created or properly licensed.

## 3. Core player loop

1. Enter the main menu.
2. Select a faction and an available squad.
3. Review the squad roster and choose a starting soldier.
4. Deploy into a team match.
5. Work with teammates to contest objectives.
6. Switch between available living squad members when useful.
7. If the controlled soldier is eliminated, continue as another available squad member when one remains.
8. Earn coins from valid eliminations and completed objectives.
9. Spend earned coins on eligible weapons from the selected faction's catalogue.
10. Return to the menu and prepare for another match.

The exact spawn, reinforcement, and match-end rules are TBD and require playtesting.

## 4. Factions and historical approach

The initial playable factions are:

- **United States**
- **Germany**
- **Soviet Union**
- **Japan**

Each faction receives a separate weapon catalogue based on historically documented equipment from the appropriate WWII period. Historical research must verify dates, theatre context, names, and faction availability before an item is added.

The game must not glorify Nazi ideology, imperial aggression, atrocities, or extremist movements. Factions are historical gameplay teams, not endorsements. Avoid extremist recruitment material, hateful slogans, and celebratory depictions of atrocities.

## 5. Squad system

### 5.1 Squad roster

Squad size varies by squad type. The design should support different roster sizes rather than force every squad into one fixed number. Exact sizes and squad types are TBD and should be selected after performance and balance testing on Roblox.

### 5.2 Player control

- The player begins controlling one soldier in the selected squad.
- The player may switch to another available living member of that squad.
- When the currently controlled soldier is eliminated, the player may continue with another available squad member.
- When no squad members remain available, the player follows the match's respawn or redeployment rules. Those rules are TBD.

Switching must be reliable, understandable, and server-authoritative. The system must prevent duplicate active characters and invalid control states.

### 5.3 Squad roles

The game will include the main role categories familiar from squad-based WWII games, with the final class list and exact abilities to be specified in a separate class catalogue.

Each role must have a clear team purpose. No class should be mandatory for every match, and class abilities must be balanced for Roblox controls, performance, and age-appropriate presentation.

## 6. Match structure and objectives

A standard match is expected to contain:

1. **Lobby and briefing:** show the map, teams, and simple objective instructions.
2. **Squad selection:** choose an available squad and starting soldier.
3. **Deployment:** enter the active match area.
4. **Objective phase:** teams capture, defend, or complete objectives.
5. **Match progression:** objective control may move the active frontline or unlock the next objective stage.
6. **Match conclusion:** determine the winning team using the selected mode's rules.
7. **After-action screen:** summarize team contribution, objective participation, and coins earned.

Initial mode recommendation: an objective-based team mode with a sequence of capture areas. This is a proposed starting point, not an owner-confirmed final mode. Match duration, team size, capture rules, ticket system, and respawn rules remain TBD.

## 7. Maps and operations

Enloxted will use original fictional maps set in historically grounded regions. A real location may inspire research, but the playable layout, routes, objective placement, landmark arrangement, and mission flow must be independently designed.

Initial map concepts are documented in [GAME_SCENARIO.md](GAME_SCENARIO.md). Each production map requires:
- A clear gameplay silhouette and readable navigation.
- Multiple useful squad routes without excessive visual clutter.
- Objectives that support coordinated team play.
- Performance-aware geometry, lighting, and effects for supported Roblox devices.
- Historical review of any specific date, building, insignia, or equipment shown.
- Original or properly licensed models, textures, audio, and visual references.

## 8. Weapons and equipment progression

- Each faction has its own historically grounded weapon catalogue.
- Earned coins can be spent on weapons.
- Clothing is not part of the current coin-purchase plan.
- Weapon names, availability, prices, unlock order, and balancing values are TBD.
- Weapon behavior is designed as fictional game mechanics and must not become real-world weapon instructions.
- All weapon assets, animations, sounds, icons, and descriptions must be original or properly licensed.

## 9. Economy and rewards

### Confirmed reward direction

- A valid credited elimination awards **10 coins**.
- Completing map objectives also awards coins.
- Earned coins are used to purchase weapons.

### Rules to define before implementation

- Exact objective reward values.
- Whether assists or team actions receive rewards.
- Duplicate, self-inflicted, idle, or repeated farming prevention.
- Whether rewards are capped per match.
- Purchase prices and unlock requirements.

All rewards and purchases must be validated on the server. The client must never be trusted to award coins or approve a purchase.

## 10. Paid products

The owner wants paid offerings broadly inspired by the kinds of purchases found in Enlisted, excluding clothing. The exact product list and pricing are not yet approved.

Before any paid product is implemented, define its contents, price, duration, and gameplay effect. Do not use paid random rewards, loot boxes, gambling mechanics, deceptive prompts, or pressure tactics. Core match participation must remain available without payment, and paid products must not make free players competitively helpless.

## 11. User interface and accessibility

The interface should be original and optimized for Roblox:
- Main menu and faction selection.
- Squad selection and roster display.
- Clear class and equipment information.
- Readable objective markers and match status.
- Simple control-switch feedback.
- After-action summary and coin balance.
- Responsive layouts for supported screen sizes and input methods.

Do not reproduce another game's screen layouts, iconography, typography, menu wording, or distinctive visual presentation.

## 12. Technical direction for Roblox

The implementation should use a server-authoritative architecture for match state, squad membership, eliminations, rewards, and purchases.

Key systems to design separately:
- Match and round state.
- Faction assignment and team balancing.
- Squad roster and soldier state.
- Character control switching.
- Objective ownership and progress.
- Coin ledger and weapon purchases.
- Data persistence and safe saving.
- UI state replication.
- Moderation, reporting, and player safety.
- Performance monitoring and exploit resistance.

Use Roblox-supported APIs and current stable tooling at implementation time. Keep gameplay logic modular and document remote events, validation rules, and data ownership.

## 13. Quality goals

The first playable prototype should prove:
- Two teams can join and complete one objective-based match.
- A player can deploy with a squad.
- A player can switch between available squad members.
- Squad continuation works after a soldier is eliminated.
- Valid eliminations award 10 coins exactly once.
- Objective completion awards the configured coin reward.
- Weapon purchases correctly validate and persist.
- The experience performs acceptably on the agreed target devices.

The first release scope should be smaller than the long-term vision. Add factions, classes, maps, and content in tested increments rather than shipping an unverified large feature set.

## 14. Production phases

1. **Project definition:** approve the scenario, GDD, scope, and unresolved decisions.
2. **Prototype:** validate movement, camera, squad control, and one objective.
3. **Core systems:** implement teams, squads, classes, match flow, rewards, and saving.
4. **Vertical slice:** deliver one polished map with a representative faction and full match loop.
5. **Content production:** add further maps, factions, classes, and faction equipment catalogues.
6. **Economy review:** test unlock pacing and finalize fair paid products, if any.
7. **QA and optimization:** test exploits, persistence, device performance, accessibility, and moderation.
8. **Release preparation:** complete Roblox experience settings, store information, safety review, and launch checks.
9. **Live updates:** monitor feedback, fix defects, and add content in controlled updates.

## 15. Open decisions

The following must be resolved during detailed design and testing:
- Initial release faction and map scope.
- Exact squad types and roster sizes.
- Final class catalogue and class limits.
- Match team size, duration, objective count, and victory rules.
- Respawn and redeployment behavior after a squad is exhausted.
- Exact weapon catalogue and coin prices.
- Objective reward values and anti-farming limits.
- Paid product catalogue and pricing.
- Supported devices and minimum performance target.
- Historical references and review process for each map and equipment item.

## 16. Intellectual-property and originality checklist

Before accepting any content:
- Do not copy another game's campaign text, dialogue, mission sequence, map geometry, objective layout, UI, icons, art, models, animations, sound, code, branding, or distinctive presentation.
- Use other games only to understand broad genre conventions and player expectations.
- Create original names, writing, layouts, visual design, and balancing.
- Verify licenses and provenance for every third-party asset.
- Keep a record of sources used for historical facts.
- Seek qualified legal review if the project later needs a formal intellectual-property clearance.

This document describes an originality process; it is not a legal guarantee that every future asset or feature is non-infringing.

---

**Document status:** Initial GDD draft. Confirmed owner decisions are separated from proposals and unresolved values. Update this document when the owner approves or changes a project decision.
