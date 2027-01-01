# Maintenance release roadmap

## 2027-01-01 — v2.0.8 maintenance build

v2.0.8 is approved for local packaging. The Naowh reminder reuse regression
is the selected fix. The original proposal below records the selection
criteria. P0 client testing and publication remain outstanding.

Start from v2.0.7 (`b864c57`). Aim for a compatibility and reliability
patch. Use v2.0.8 as a planning label only. Keep v2.0.7 until a version
change is explicitly approved. No release date is committed.

## 1. Establish what fails

Run [P0 items 01–03](OPEN_ITEMS.md) using the [manual checklist](TESTING.md).
First capture an upgrade with existing settings. Use that same starting
profile for comparisons. Record each configuration separately.

| Client | Standalone | With EllesmereUI | Additional cases |
| --- | --- | --- | --- |
| Retail 12.1.7 | Upgrade, settings, native XP and bars | Sidebar, XP handoff, Target auras | BigWigs with absorb frames |
| Forever 16001 | Upgrade, pets, inventory, XP and bars | Pet coexistence, Bags ownership | Naowh alone and with EllesmereUI, including fishing |

Log results in [CURRENT_STATE.md](CURRENT_STATE.md). Mark unavailable
configurations untested. Reproduce failures with the smallest addon set
that still triggers them and record the affected versions.

## 2. Select and verify fixes

Prioritize data loss, load errors and blocked actions, then duplicate owners,
missed events and incorrect XP. Use P1 items 04–06 to check calculations,
presentation and translations. Bring P2 cases forward when a fix touches
those paths. Keep unrelated changes out of the patch.

For each approved fix, add an offline regression case where feasible, run
the full suite and repeat the failing scenario and its disable/reload path
on the candidate. Compare against the same baseline configuration. If
testing finds no issue worth shipping, retain v2.0.7 and record coverage.

## 3. Make the release decision

- Require passing offline checks and documented P0 results on the candidate.
  Flag missing coverage for an explicit decision before release. Hold for
  unresolved data loss, load failures, protected-action errors or ownership
  regressions. List remaining lower-risk gaps in the release review.
- After version approval, synchronize metadata and notes per AGENTS.md.
  Review the diff, commit approved changes, package from a clean tree and
  verify the ZIP revision and SHA-256 against the manifest.
- Publish only with authorization. Track GitHub, CurseForge moderation and
  the independent Wago upload separately.

## Later feature decisions

Cross-character search is the first candidate for evaluation. Compare
EllesmereUI Bags and Naowh coverage with actual unmet needs by client.
If a gap remains, propose a read-only search of cached bags and personal
banks with cache age, sorting and asynchronous item details. Exclude new
scanners. Focus aura styling needs a fresh request and comparison with
EllesmereUI. Fog and the combined reset remain deferred under the
[existing constraints](OPEN_ITEMS.md#explicitly-deferred-product-work).
