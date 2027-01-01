# Verification and release checklist

## Offline

Use `python tools/check.py` with Lupa 2.8 installed. Tests run under Lua 5.1 with mocked WoW/EUI APIs. They verify behavior against the mock contract, not compatibility with every future client.

Run `.venv/bin/python tools/check.py` from the repository root. Use the
current runner for the suite inventory. Extend coverage for fixes and keep
existing assertions unless the underlying contract has explicitly changed.

## In game on v2.0.7 and the candidate

Record [queue ID](OPEN_ITEMS.md), date, revision, client build, locale,
addon versions and enabled modules, steps, expected and observed behavior,
and pass/fail/untested in CURRENT_STATE.md. Redact personal data from logs.

1. Back up SavedVariables. Upgrade with existing settings on each client.
   Compare custom values, legacy data, layouts and two characters' pet
   choices after reload and relog. Keep reset testing on a separate profile.
2. Start standalone with optional addons disabled. Open `/faftools`, navigate
   all available pages, change a setting and reload. Repeat with EllesmereUI
   and check sidebar placement. Check for new errors after hovering controls.
3. On Forever, test specific and random favorite pets with EllesmereUI Auto
   Summon Pet off. Check mount, combat and PvP guards and inventory updates.
   Test both summon options together separately and document any competition.
4. Toggle each external owner in queue 02, reload and check pages, displays,
   tooltips and cache preservation. Disable the owner and verify restoration.
   Retail must never activate Fafnyir inventory.
5. Run queue 03 before, during and after combat. Include paging, vehicles,
   normal left-click, fishing Ctrl-click dismissal and pooled reminder reuse.
   Inspect logs for taint and verify native behavior after disabling.
6. With Fafnyir owning XP, compare two completed quests before and after
   turn-in or abandonment. Check rested overlap, disabled and max-level states.
   With EllesmereUI, verify only its bar appears and Forecast still works.
7. Follow queues 04–07 for additional cases. For Target aura changes test
   6/7/12/13 icons, filters, combat and target switching with EllesmereUI.

## Packaging

Only package from a clean committed source tree using tools/package.py. Review docs/OPEN_ITEMS.md before calling a build a release. The packager reruns checks and checks ZIP contents; it does not install, publish, or certify in-game behavior.

## Consolidation validation evidence (2026-08-27)

All offline suites passed against the exact baseline. Temporary-copy negative probes confirmed that checks fail when Quest XP calculation is disabled, Focus source application is removed, or the Flyout module is dropped from the TOC. No production source was changed for these probes.
