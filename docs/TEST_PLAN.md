# Enloxted Test Plan

> Status: Initial verification plan. This document describes checks to perform; it does not claim that local builds, Studio sync, gameplay, or release tests have passed.

## 1. Verification principles

- Record the exact commit, tool versions, environment, steps, and outcome for each test run.
- Separate automated repository checks from local build checks and Roblox Studio runtime checks.
- Do not mark a feature complete without evidence against its acceptance criteria.
- Test only approved functionality. The current bootstrap contains no gameplay systems.
- Never publish or release a place without the project owner's explicit approval.

## 2. Current repository checks

Run these checks for every pull request:

- [ ] GitHub Actions project validation passes.
- [ ] Documentation validation passes.
- [ ] `default.project.json` parses and all mapped source paths exist.
- [ ] `rokit.toml` pins the expected Rojo version.
- [ ] No secrets, generated place files, or unrelated local artifacts are committed.
- [ ] AI/project instructions and canonical documents agree on the status of decisions.

A passing CI run verifies repository structure and documentation only.

## 3. Local Rojo build

On a development machine with Roblox Studio and Rokit installed:

1. Clone the repository and check out the pull request branch.
2. Run `rokit install`.
3. Run `rojo --version` and confirm the pinned version.
4. Run `rojo build -o Enloxted.rbxlx`.
5. Confirm the command exits successfully and the generated place file exists.
6. Review build output for missing paths or warnings.
7. Do not commit the generated place file unless the repository's asset workflow is deliberately changed.

- [ ] Local build completed.
- [ ] Build output reviewed.
- [ ] Commit SHA and tool versions recorded.

## 4. Roblox Studio synchronization

1. Open a disposable test place in Roblox Studio.
2. Start `rojo serve` from the repository root.
3. Connect the Rojo Studio plugin to the local server.
4. Confirm the mapped folders appear under the expected DataModel services.
5. Confirm the shared, server, and client bootstrap scripts appear in their intended locations.
6. Confirm there are no unexpected duplicate instances or sync errors.
7. Stop the server and close the disposable place without publishing.

- [ ] Studio connected to Rojo.
- [ ] DataModel paths match `default.project.json`.
- [ ] No sync errors observed.
- [ ] No place published.

## 5. Bootstrap runtime smoke test

This section applies only after the local build and Studio sync pass.

- [ ] The test place opens without a load error.
- [ ] The empty shared module can be required by a temporary test harness.
- [ ] Server and client bootstrap scripts load without runtime errors.
- [ ] Output contains no unexpected errors or warnings.
- [ ] No unapproved gameplay behavior runs.

Do not add temporary test behavior to production bootstrap files.

## 6. Future gameplay test areas

These are placeholders. They are not testable until the relevant systems are approved and implemented.

| Area | Required coverage before acceptance | Status |
|---|---|---|
| Squad lifecycle | Roster creation, member switching, eliminated members, exhausted squad, respawn and disconnect edge cases | Not implemented |
| Faction rules | Team selection, permitted content, team changes and invalid requests | Not implemented |
| Rewards | Exactly-once reward credit, server validation, duplicate events and invalid elimination reports | Not implemented |
| Objectives | Completion criteria, contested states, reward validation and match-end transitions | Not implemented |
| Purchases and persistence | Server-side balance checks, duplicate requests, save/load, failures and data integrity | Not implemented |
| Multiplayer | Replication, latency, player departure, reconnect and server authority | Not implemented |
| Safety and moderation | Age-appropriate content, reporting/moderation workflows and privacy review | Not implemented |
| Performance | Supported-device baseline, memory, frame rate, server load and network usage | Targets TBD |

## 7. Release gate

A release candidate must not proceed until all applicable items are checked:

- [ ] Project baseline and release scope explicitly approved by the owner.
- [ ] Required CI checks pass on the exact release commit.
- [ ] Local Rojo build succeeds.
- [ ] Roblox Studio synchronization and runtime smoke tests pass.
- [ ] Implemented features pass documented acceptance tests.
- [ ] Multiplayer and performance tests meet approved targets.
- [ ] Third-party asset and code licenses are reviewed and recorded.
- [ ] Roblox content, privacy, moderation, and monetization requirements are reviewed.
- [ ] Backup and rollback approach is documented.
- [ ] Owner explicitly approves publishing.

## 8. Test record template

For each test run, record:

| Field | Value |
|---|---|
| Date | |
| Commit SHA | |
| Tester | |
| Environment / device | |
| Roblox Studio version | |
| Rojo version | |
| Test section | |
| Result | Pass / Fail / Blocked |
| Evidence or issue link | |
| Notes | |
