# ENLOXTED — Roblox Technical Architecture

> **Status:** Initial architecture proposal for the Roblox implementation. It translates the current product direction into software boundaries. It does not authorize implementation of unresolved gameplay values. Use current official Roblox documentation when selecting APIs and verify API status at implementation time.

## 1. Architecture goals

- Keep authoritative game state on Roblox servers.
- Make squad control, match flow, objectives, rewards, and purchases independently testable.
- Support four factions and faction-specific item catalogues without duplicating core systems.
- Keep client code focused on input, presentation, and user interface.
- Design for Roblox networking limits, supported devices, and graceful failure.
- Keep all maps, interfaces, assets, and code original or properly licensed.

## 2. Runtime model

Use Roblox's client-server model.

### Server responsibilities

The server is authoritative for:
- Match phase and team assignment.
- Faction eligibility and squad membership.
- Soldier life state and control-switch eligibility.
- Objective ownership, progress, and completion.
- Elimination attribution and coin awards.
- Weapon ownership, unlocks, and purchases.
- Persistent player progression.
- Rate limits and validation for client requests.

### Client responsibilities

The client handles:
- Input and camera presentation.
- Local UI and menus.
- Squad roster and objective display.
- Visual feedback for accepted server state.
- Local effects that do not determine gameplay outcomes.

The client must never decide its own coin balance, purchase success, objective completion, elimination reward, or authoritative soldier state.

## 3. Proposed project structure

Organize the Roblox place using a clear Rojo-compatible source layout. Exact file names may change during implementation, but preserve these responsibility boundaries.

```text
src/
  ReplicatedStorage/
    Shared/
      Config/
        Factions
        Classes
        SquadDefinitions
        WeaponCatalogues
        MatchModes
      Types/
      Network/
      Utilities/
    Remotes/
  ServerScriptService/
    Server/
      Bootstrap
      Services/
        MatchService
        FactionService
        SquadService
        SoldierService
        ObjectiveService
        CombatResolutionService
        RewardService
        InventoryService
        PurchaseService
        PlayerDataService
        ModerationService
      Persistence/
      Validation/
  StarterPlayer/
    StarterPlayerScripts/
      Client/
        Bootstrap
        Controllers/
          InputController
          CameraController
          MatchController
          SquadController
          ObjectiveController
          InventoryController
          UIController
  StarterGui/
    Screens/
  Workspace/
    Map/
  ServerStorage/
    ServerAssets/
```

This is a logical layout proposal. Keep server-only logic and sensitive configuration out of replicated containers. Only data intentionally visible to clients belongs in ReplicatedStorage.

## 4. Core services and contracts

### MatchService

Owns the match lifecycle:
- Waiting / lobby.
- Team and squad selection.
- Deployment.
- Active objectives.
- Match completion.
- Results and return to lobby.

It validates phase transitions and prevents actions that are invalid for the current phase.

### FactionService

Owns the four playable factions:
- United States.
- Germany.
- Soviet Union.
- Japan.

It validates faction selection, team assignment, and faction-specific catalogue access. Historical item availability is driven by reviewed configuration, not client input.

### SquadService

Owns squad creation, membership, roster size by squad definition, and member availability.

It must ensure:
- A player belongs to only one active squad at a time.
- A soldier cannot be controlled by two players.
- Roster changes are validated on the server.
- Squad definitions are configuration-driven.
- Leaving, disconnecting, or rejoining cannot corrupt membership.

### SoldierService

Owns soldier life state and player-to-soldier control association.

Control switching is a server-validated request. The server verifies that the target soldier belongs to the player's squad, is available, and is valid for the current match phase. The client receives the accepted active-soldier state and updates its camera and UI.

If a controlled soldier is eliminated, the server selects or offers the next eligible squad member according to the agreed squad-continuation rules. If no member remains, the player follows the separately defined redeployment rule. That rule remains TBD.

### ObjectiveService

Owns objective state:
- Available.
- Contested.
- Controlled by a team.
- Completed, where applicable.

The server calculates objective progress from validated player presence and match rules. Clients display replicated objective state but cannot set progress or claim completion.

### CombatResolutionService

Owns game-level elimination resolution and attribution. It receives validated gameplay events from the combat system, checks that an elimination is legitimate and not already processed, then emits one authoritative elimination event.

This is a game-software responsibility only; weapon handling and combat are fictional game mechanics.

### RewardService

Applies the confirmed reward direction:
- 10 coins for a valid credited elimination.
- Additional coins for map objectives, with exact values TBD.

It processes each eligible event once, applies server-side anti-farming checks, and records the reason for each award. Repeated, forged, or duplicate client requests must not create rewards.

### InventoryService and PurchaseService

InventoryService reads the player's owned and unlocked game items. PurchaseService validates:
- The item exists in the server catalogue.
- The item belongs to the selected faction or is otherwise explicitly allowed.
- The player meets unlock requirements.
- The player has sufficient earned currency.
- The transaction has not already been processed.

The server performs the balance deduction and ownership update as one safe transaction. The client only requests a purchase and displays the server's result.

### PlayerDataService

Owns loading, validation, saving, and recovery of persistent progression. Store only necessary data, use versioned schemas, handle throttling and failures, and avoid overwriting valid saved data with incomplete defaults.

## 5. Network API design

Use a small, documented set of RemoteEvents and RemoteFunctions. Names below are illustrative and must be reviewed before implementation.

### Client-to-server requests

- `RequestFactionSelection`
- `RequestSquadSelection`
- `RequestSoldierSwitch`
- `RequestObjectiveInteraction`
- `RequestWeaponPurchase`
- `RequestLoadoutSelection`

### Server-to-client updates

- `MatchStateChanged`
- `SquadRosterUpdated`
- `ActiveSoldierChanged`
- `SoldierStateChanged`
- `ObjectiveStateChanged`
- `CurrencyBalanceChanged`
- `InventoryUpdated`
- `PurchaseResult`
- `MatchResultsReady`

Every client request must be validated for type, size, rate, player state, match phase, ownership, and permission. Never accept a client-supplied price, coin award, target team, objective completion, or authoritative item definition.

Prefer server-to-client events for state updates. Use request/response functions only where a response is required and can be safely bounded.

## 6. Data model proposal

Persist only stable player progression, not transient match state.

Example logical player record:

```lua
{
    schemaVersion = 1,
    coins = 0,
    ownedWeapons = {},
    unlockedItems = {},
    selectedFaction = nil,
    selectedSquadByFaction = {},
    statistics = {
        validEliminations = 0,
        objectivesCompleted = 0
    }
}
```

This is an illustrative schema, not production-ready code. Validate every field on load. Define migration behavior before changing the schema. Do not store unnecessary personal information.

Transient match state such as current soldier, objective progress, and team assignment belongs in server memory and is discarded or summarized at match end.

## 7. Configuration-driven content

Keep content definitions separate from service logic.

Configuration categories:
- Faction definitions.
- Squad definitions and allowed roster sizes.
- Class definitions.
- Faction weapon catalogues.
- Unlock and coin prices.
- Objective reward values.
- Match mode settings.
- Map rotation and map metadata.

The server reads authoritative configuration. Client-visible copies may contain only fields needed for presentation. Do not place secrets or privileged server logic in replicated configuration.

## 8. Persistence and transaction safety

- Use Roblox DataStoreService through a dedicated persistence layer.
- Use protected calls and bounded retry behavior.
- Use UpdateAsync-style safe updates where concurrent writes could otherwise overwrite data.
- Keep a schema version and explicit migration functions.
- Avoid saving every small UI change; save meaningful progression changes safely.
- Handle player departure and server shutdown without assuming every save will succeed.
- Make purchase and reward operations idempotent where possible.
- Log non-sensitive transaction outcomes for debugging and abuse investigation.

Exact data retention, retry limits, and save cadence are implementation decisions to verify against current Roblox guidance.

## 9. Security and exploit resistance

Treat every client message as untrusted.

Required controls:
- Validate all remote arguments and reject unexpected values.
- Check player state, match phase, ownership, and permissions on the server.
- Apply per-player rate limits.
- Prevent duplicate reward and purchase processing.
- Never trust client-side currency, damage, objective progress, or inventory.
- Keep server-only assets and logic in server-only services.
- Avoid exposing internal error details to clients.
- Record suspicious patterns proportionately and provide a safe moderation process.

Security checks must be implemented in the service that owns the state, not only in UI code.

## 10. Performance and scalability

- Profile on representative low-end supported devices before setting targets.
- Keep replicated state small and send updates only when meaningful state changes occur.
- Avoid unnecessary per-frame server work.
- Use spatial and objective logic that scales with the actual player and squad limits.
- Stream or simplify map content where appropriate for the selected experience.
- Budget effects, animation, physics, and network traffic.
- Test server performance with realistic match populations before increasing player caps.

Player count, squad count, map size, and device targets remain TBD.

## 11. Testing strategy

### Unit-level tests

Test validation and state transitions for:
- Match phase changes.
- Faction selection.
- Squad membership.
- Soldier switching.
- Objective progress.
- Elimination attribution.
- Coin reward idempotency.
- Weapon purchase validation.
- Data schema migration.

### Integration tests

Test full flows:
- Join, choose faction, select squad, and deploy.
- Switch squad member and continue after elimination.
- Earn exactly 10 coins for a valid elimination.
- Earn objective coins once per valid completion.
- Purchase an eligible weapon and persist ownership.
- Disconnect during a match and reconnect without corrupting data.

### Abuse and failure tests

Test malformed remote arguments, request spam, duplicate events, insufficient currency, invalid faction items, save failures, and player departure during transactions.

## 12. Implementation sequence

1. Confirm the GDD scope and target devices.
2. Establish the Rojo project layout and Roblox Studio sync workflow.
3. Build the match lifecycle and team assignment.
4. Build squad membership and soldier control switching.
5. Build one objective type and objective replication.
6. Build server-authoritative elimination and reward processing.
7. Build inventory, weapon purchase validation, and persistence.
8. Add class and faction configurations.
9. Build one original vertical-slice map and test the complete loop.
10. Profile, test exploits, and improve usability.
11. Expand content incrementally after the vertical slice is stable.

## 13. Unresolved technical/product decisions

- Target devices and minimum performance target.
- Initial maximum players per server.
- Initial squad types and exact roster sizes.
- Final class list and class-specific abilities.
- Match mode, objective rules, match duration, and victory conditions.
- Redeployment behavior when a squad is exhausted.
- Exact objective reward values.
- Final weapon catalogue, unlock requirements, and prices.
- Paid products, if any, and their gameplay effects.
- Data retention and moderation requirements.

Do not silently invent these values during implementation. Recommend a default with rationale, record it as a proposal, and distinguish it from an owner-confirmed decision.

## 14. Official references to verify during implementation

Use current official Roblox documentation as the source of truth for APIs and platform requirements:
- Creator Hub: https://create.roblox.com/docs
- Client-server runtime: https://create.roblox.com/docs/projects/client-server
- Remote events and callbacks: https://create.roblox.com/docs/scripting/events/remote
- Data stores: https://create.roblox.com/docs/cloud-services/data-stores
- Security and cheat mitigation: https://create.roblox.com/docs/scripting/security/security-tactics
- Performance optimization: https://create.roblox.com/docs/performance-optimization

Re-check documentation and API status when implementation begins. Do not assume a remembered API signature or platform limit is still current.

---

**Document status:** Initial technical architecture proposal. It is a design document, not implemented code. Confirmed product decisions and unresolved values remain separated.
