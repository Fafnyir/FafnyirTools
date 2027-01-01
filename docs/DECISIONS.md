# Reconciled decisions

## 2027-01-01 — v2.0.8 maintenance build

The user requested a maintenance release based on installed addon comparison
and explicitly approved v2.0.8. Limit changes to the reproduced Naowh reminder
reuse issue, regression tests and release records. Retain both interface lists.

## 2026-12-21 — Release planning

The user requested updated v2.0.7 instructions, a prioritized backlog and a next-release roadmap. The maintenance scope and v2.0.8 label are proposals. No version change, feature implementation or publication was requested.

## 2026-12-02 — Retail 12.1.7 TOC update

The user requested a TOC update. Add interface `120107` for the installed
Retail 12.1.7 client, matching EllesmereUI's installed TOC. Keep existing
interface entries, including WoW Forever `16001`.

## 2026-11-26 — Restore companion summoning on Forever

At the user's direction, restore Fafnyir Tools' Permanent Companion Pet option
on WoW Forever because the equivalent EllesmereUI behavior is inconsistent.
Reuse the existing default-off implementation, preserved per-character choices,
migration and safety guards. Do not alter EllesmereUI settings. Companion event
subscriptions coexist with Forever inventory events rather than replacing them.

## 2026-11-08 — Fafnyir Tools sidebar position

Insert the independent Fafnyir Tools group at position one in EllesmereUI's
public addon-group list. This deliberately places Fafnyir Tools above NaowhUI
and the EllesmereUI suite block without joining or relabeling any native group.
On the `PLAYER_LOGIN` retry, reposition an existing Fafnyir group as well as
creating a missing one, because NaowhUI performs its own position-one insertion
during that event.

## 2026-11-08 — Forever overlap ownership

Yield Fafnyir's Forever inventory implementation whenever EllesmereUI Bags is
loaded or Naowh Forever's QoL Alt Item Counts is active. Yield standalone XP
while Naowh's QoL XP Bar is active and yield standalone FPS while Naowh's Top
Bar FPS/MS readout is active. Detect Naowh's published settings rather than the
mere presence of the addon, preserve every dormant Fafnyir setting/cache, and
use optional dependency ordering so ownership is known before module
registration. Ownership changes are applied on the next UI load; do not hook
or rewrite another addon's settings.

## 2026-11-01 — Standalone native XP options

Supersede the blanket 2026-10-06 XP retirement only when EllesmereUI is not
loaded. Add a standalone XP & Progression page for current-XP gradient,
rested-XP gradient, orientation, completed Quest XP overlay, colors and reset.
Target Blizzard's native Experience entry in `StatusTrackingBarManager`, not
the retired EllesmereUI frame names. Keep current XP above rested XP and Quest
XP behind both. Retain #5563FF→#C561FF, #4F8FFF and #FF9600 defaults. Gate the
module, defaults, XP/quest events and global-transfer schema off in EllesmereUI
integration mode, where legacy `xpBar` data remains dormant and untouched.

Screenshot follow-up: the Hide Segment Ticks/clean-frame trial did not correct
the native end caps and is explicitly removed. Preserve Blizzard's outer frame,
segment ticks and exhaustion pip. The mismatch comes from replacing a shaped
atlas with a fully opaque solid texture, so mask every custom current, rested
and Quest texture with the active client's native XP-background atlas. Reapply
the selected textures in Blizzard's XP texture-update call itself rather than
through `C_Timer.After(0)`; the delayed handoff visibly flickers between native
and custom art.
Use the captured native Experience fill atlas as the mask source; the
background atlas is translucent and visibly fades the configured colors.
Do not depend on Blizzard's cumulative rested prediction texture for custom
styling. While the Rested XP Gradient is enabled, make that native texture
transparent and draw a dedicated segment beginning at current XP with width
derived from `GetXPExhaustion()`. Keep it at ARTWORK -1 above Quest XP (-2),
and restore the captured native prediction texture when disabled.

## 2026-11-01 — Resizable standalone settings window

Make only the native standalone settings window resizable. Use a bottom-right
grip, bound the unscaled frame to 760×520 through 1200×850, and rebuild the
current page after resizing so scroll content and three-column rows match the
new width. Persist width and height as installation-local state excluded from
global export. Provide an About-page reset to the original 920×620 size. Do
not alter EllesmereUI's options window.

Screenshot follow-up: use 44-unit rows for standalone label-only `DualRow`
content and vertically center its text. Retain 58-unit rows whenever either
cell contains an interactive control so the spacing correction does not crowd
buttons, toggles, inputs, selectors or sliders.

## 2026-10-31 — Standalone minimap launcher

Create a standard circular minimap button only in standalone mode. Left-click
toggles the native Fafnyir Tools window and left-drag moves the button around
the minimap edge. Save the angle in FafnyirToolsDB but exclude it from global
transfer as device/layout state. Do not create a second launcher when
EllesmereUI is installed.

## 2026-10-31 — Standalone mouseover action bars

Place a default-off Mouseover Action Bars feature in the existing Action Bars
page. Cover Blizzard's primary, multi, Pet and Stance bars, treat each bar as an
independent hover group, and offer a saved 0–100% faded opacity. Change only
visual alpha and hover hooks; do not alter secure attributes, clicks, paging or
spell state. Restore full opacity on disable. Keep the feature standalone-only
because EllesmereUI replaces/owns the action-bar surface in integration mode.
After in-game testing showed initial enablement needs a reload, add the standard
Reload Now/Later confirmation for off-to-on transitions. Expose a separate
saved toggle for Action Bars 1–8, Pet Bar and Stance Bar; individual choices and
opacity changes remain live. Include Micro Menu and Bag Bar as two additional
independent saved hover groups.

## 2026-10-31 — Standalone default-tooltip health bar

Add a default-off standalone QoL toggle that hides only Blizzard's default unit
tooltip health strip. Use `GameTooltipStatusBar:SetAlpha` plus a secure Show
hook instead of hiding the frame, so the change remains reversible and avoids
tooltip visibility taint. Do not register the feature with EllesmereUI loaded;
the current EllesmereUI Blizzard Tooltip module owns an equivalent setting.

## 2026-10-31 — Consolidate three author-owned legacy addons

Include HideTargetRepColor, FPSDisplay and NicerDamage in the v2 standalone
product. Do not duplicate HideTargetRepColor because its behavior already
exists in `HideStatusTextures.lua`. Add FPSDisplay and NicerDamage only when
EllesmereUI is absent, default both off, and retain their recognizable original
behavior. Save FPS position locally but exclude it from global transfer; export
the portable FPS preferences and damage-font toggle. Bundle only the required
Luckiest Guy font with its Apache 2.0 license and record all three source repos.
Changing the damage font requires Reload Now/Later.

## 2026-10-31 — Standalone native Resting controls

Add default-off standalone controls for Blizzard's own Player Rest icon rather
than creating a duplicate animation. Allow horizontal/vertical offsets and
hide-at-effective-max-level, preserve Blizzard's native visibility updates, and
restore the exact original anchors when disabled or reset. Keep the established
EllesmereUI Resting implementation unchanged and do not register this native
controller when EllesmereUI is installed.

The expanded -500/+500 and -300/+300 full-width trial was rejected after it made
horizontal adjustment too coarse and pushed later controls below the visible
section. The following two-column +/-50 trial still omitted Vertical and Reset
in the live viewport. Use a single three-column row for Horizontal, Vertical
and Reset, with -25 to +25 on each axis. Preserve double-clicking either slider
to return that axis to zero.

2026-10-31 correction: WoW Slider frames do not support `OnDoubleClick`; the
handler aborted QoL page construction. Remove double-click reset and use the
visible Reset button as the only supported reset path.

2026-10-31 follow-up: extend only Native Resting Horizontal Offset to the
asymmetric -25 through +140 range. Keep Vertical at -25 through +25.

2026-10-31 enable lifecycle: when Native Resting Controls changes from off to
on, show the standard secure Reload Now/Later confirmation. Do not require a
reload for disabling or ordinary option changes.

## 2026-10-31 — Standalone-capability v2 test

Build an isolated v2.0.0 test in which EllesmereUI and FafnyirMedia are
optional. Retain one addon identity, database and codebase. When EllesmereUI is
present, preserve the complete current integration. Without it, expose only
features that have a legitimate native implementation through a Fafnyir Tools
window opened by `/faftools`. Do not fake EllesmereUI-owned frames or silently
map integration settings onto unrelated Blizzard UI. Preserve dormant settings
so installing EllesmereUI later restores those features.

After the first standalone screenshot, skin only the native Fafnyir Tools
window with the established Fafnyir palette. Use FafnyirMedia's SharedMedia
font `- THE FONT` when available and retain a standard Blizzard-font fallback
so FafnyirMedia remains optional. Do not restyle EllesmereUI's own options.

After reviewing Trial 1 in game, retain the palette and font but reduce the
uniform blue treatment: compact the header/window/sidebar, keep controls dark,
use hover color sparingly, replace the full lavender selected tab with a slim
secondary accent, and use only subtle borders/dividers. Fix the header layering
so the title and subtitle remain visible.

The user selected Naowh Smart Reminders as the visual reference for the next
standalone skin. Follow its compact charcoal title bar, horizontal tabs, dark
row panels, restrained borders and clear content hierarchy, but replace the
reference blue everywhere with the exact Fafnyir secondary color `#6358B8`.
Continue using FafnyirMedia's `- THE FONT`.

2026-11-01 font follow-up: supersede that font choice for the current standalone
skin and request the FafnyirMedia SharedMedia key `- Roboto`. Keep the standard
Blizzard fallback because FafnyirMedia remains optional. Do not alter fonts in
EllesmereUI integration mode.

After FafnyirMedia registered `- Roboto SemiBold`, supersede the regular Roboto
choice with that exact key. Retain the same fallback and integration boundary.

Screenshot follow-up: use the emphasis weight only for title, tabs, section headings,
buttons and interface emphasis; use regular Roboto for body copy, values,
diagnostics, inputs and changelog text. Restore the missing title with separate
purple “Fafnyir” and white “Tools” strings rather than inline color markup.
Anchor slider value text to the slider itself, not to a negative offset from
the row center, so shared slider widgets remain inside every row layout.

After FafnyirMedia registered `- Roboto Bold`, replace `- Roboto SemiBold` with
that exact key for every emphasis role. Keep regular Roboto for body copy.

Next font trial: supersede the Roboto pair with the exact FafnyirMedia keys
`- THE BOLD FONT` for emphasis and `- THE FONT` for body copy. Preserve the
mixed-weight role split and standard-font fallback.
Finalize the split standalone title in all caps as `FAFNYIR TOOLS`, preserving
the purple brand word and white product word.
Next skin trial: set standalone `background` (`#0C0D0F`) alpha to 0.90 and
`surface` (`#131417`) alpha to 0.00 exactly. Do not alter the remaining palette.

## 2026-10-31 — Leveling Forecast refresh

Add an in-place Refresh button to the existing Leveling Forecast for v1.1.20.
Use EllesmereUI's supported page rebuild path so the displayed values are
recalculated only when requested. Do not add XP/quest event subscriptions,
background polling, saved settings, or XP-bar writes. Include first-pass
Simplified and Traditional Chinese strings marked for fluent review.

## 2026-11-14 — Forever Sleeping Bag XP forecast

Add the Cozy Sleeping Bag's Well-Rested quest-XP bonus to Leveling Forecast on
WoW Forever only. Detect spell 429959 through the player's aura data, clamp its
applications to three, and add one percent of each completed quest's base XP
per stack to Blizzard's adjusted reward. Show the detected bonus percentage and
added XP as a separate Forever row. Preserve the existing manual Refresh model;
do not add events, settings, polling, XP-bar writes, or any Retail behavior.

## 2026-10-30 — EllesmereUI ownership cleanup

Retire the Flyout Fix completely. Delegate offline inventory and item-count
tooltips to EllesmereUI Bags on Retail while retaining Fafnyir Tools inventory
on Forever. Delegate persistent companion-pet summoning to EllesmereUI Forever
Essentials on Forever while retaining the Fafnyir Tools feature on Retail.
Preserve all legacy SavedVariables as dormant upgrade data and do not register
options, runtime callbacks, scanners, or unnecessary events for a delegated
feature. Focus Header and Leveling Forecast remain because the audit confirmed
that their Fafnyir behavior is still distinct.

## 2026-10-18 — BigWigs border test

The user requested a test build with translations for an optional Pixels border
on BigWigs bars and icons. Add one default-off QoL toggle, style only timer bars
and their attached spell icons through BigWigs' public callbacks, and do not
write BigWigs profiles or alter its native nameplate-border controls. Include
AI-drafted Simplified and Traditional Chinese strings in the test build and
keep them marked for Yilang's fluent review.

After the first in-game pass, the user confirmed the border works but showed
the icon and bar outlines overlapping at their shared edge. Add a saved 0–10
pixel spacing slider with an upgrade-safe default of zero. Apply it only
while this border feature is enabled and restore BigWigs' native icon layout
when disabled.

The first offset implementation rebuilt generic LibCandyBar anchors and caused
the active BigWigs style's text spacing to overlap. Replace it before the next
test package: snapshot the actual style-provided icon and status-bar anchors,
adjust only their horizontal seam, and restore those exact anchors at zero or
when disabled.

The next screenshot showed BigWigs indicators positioned beside the spell icon.
Keep the icon and indicators at their native anchors and move the complete timer
bar body instead, carrying its label, duration and style-relative elements with
it. The user also requested parity with Icon History: populate a Border Style
dropdown from EllesmereUI's live border list and retain Pixels as the default.

The user then identified that BigWigs Messages icons use a separate display
path. Extend the same toggle and selected border style to the four pooled normal
message icons. Follow their visibility and fade alpha without moving message
text or changing the BigWigs profile.

Apply the single spacing slider to both displays: move timer-bar bodies away
from their fixed icons/indicators, and move normal message icons outward from
their text. Zero and disabling must restore both native layouts.

Build `752112e` still did not border message icons in game. Replace the strict
width/height/frame-level lookup with structural detection of BigWigs' four
Texture regions anchored RIGHT of FontString regions, and queue a rescan after
every public `BigWigs_Message` callback so discovery occurs while the display is
active.

Screenshot feedback confirms build `109ee90` still missed the live frame.
Retain the structural matcher and message callback, but replace the direct
`UIParent:GetChildren()` search with WoW's global `EnumerateFrames()` traversal;
keep the direct-child scan only as a compatibility fallback.

The user confirmed build `233c90c` works in game on 2026-10-18. Treat global
frame enumeration as the accepted Messages-icon discovery path for v1.1.17;
retain the direct-child fallback and do not restore either failed scan-only
approach.

After the message-icon fix passed, the user reported that changing Border Style
applied immediately but the closed dropdown label and selected-list highlight
remained stale until reload. Queue `RefreshPage(true)` after the dropdown closes
so the current value is redressed without a UI reload.

## 2026-10-18 — Extend Leveling Forecast through level 90

The user requested that the completed-quest projection continue through level
90 after v1.1.15 stopped at the first level boundary. Supersede the earlier
one-level-only decision for Midnight levels 80–90. Keep the live current-level
`UnitXPMax()` value authoritative and use bundled future requirements only when
that value matches the Midnight 12.1 curve. Fall back to the conservative
one-level overflow result when it does not match. Keep the feature read-only and
move its two long guidance messages to separate full-width rows.

After confirming the level 83 at 33.6% result in game, the user authorized a
final v1.1.16 GitHub and CurseForge release on 2026-10-18. The remaining manual
boundary scenarios are useful follow-up coverage rather than a release blocker.

## 2026-10-18 — Chinese translation worksheet workflow

For new interface strings, prefill localization worksheets with a complete
first-pass `zhCN` and `zhTW` translation when practical. Preserve formatting
tokens exactly and mark all AI-drafted entries **Needs Review**. Translator
Yilang, or another fluent reviewer, verifies official WoW terminology, natural
phrasing and in-game fit before the text is treated as approved or integrated.

## 2026-10-17 — Leveling Forecast test scope

The user authorized a v1.1.15 test build for estimated leveling from completed
quest XP and applicable bonuses such as Warband Mentored Leveling. Implement it
as a read-only QoL panel and preserve EllesmereUI's complete XP-bar ownership.
Use Blizzard-adjusted and base quest reward values to derive one effective bonus
without identifying or double-counting individual buffs. Forecast exactly only
through the current level; crossing the boundary must show next-level overflow
instead of using a hard-coded future XP table. Reopening the page refreshes the
values, avoiding new XP/quest event subscriptions.

2026-10-18: the user reported that testing passes and explicitly authorized a
final v1.1.15 release. Retain the read-only scope and publish through the
configured GitHub/CurseForge workflow. The new forecast strings may use English
fallback until reviewed Chinese translations arrive.

## 2026-10-16 — Chinese localization source

The user identified the returned worksheet as the final volunteer submission.
Treat its complete `zhCN` and `zhTW` columns as the authoritative translation
text for the first localization pass; do not machine-edit wording or silently
normalize brand terminology. Preserve the submitted workbook and keep version
v1.1.13 while producing an in-game test build. Runtime integration translates
display text only, with English fallback and neutral internal or saved keys.
The translator is **Yilang** and must receive visible credit. On 2026-10-16 the
user requested removing the unsuccessful developer locale override and sending
a normal locale-driven test build to Yilang instead.

After Yilang returned six `zhCN` and one `zhTW` wording refinements, the user
explicitly authorized incorporating them and publishing a release. Ship this as
v1.1.14 because the v1.1.13 release tag already exists. Thank Yilang visibly in
the About page and release notes.

## 2026-10-14 — Chinese localization preparation

Prepare a language-neutral volunteer worksheet while waiting to learn whether
the translator supports `zhCN`, `zhTW` or both. Keep the two locales separate,
request official WoW-client terminology, and do not add runtime localization or
machine-generated translations before reviewed volunteer text is available.
Defer historical About changelog prose and the English diagnostics body from
the first translation pass.

## 2026-10-14 — Retail TOC interface update

Add interface `120105` to FafnyirTools after the user requested a TOC update
and the installed EllesmereUI 9.5.4 TOC confirmed that interface. Preserve all
existing interface values, including Forever `16001`. The first test build kept
v1.1.12; the subsequent explicit release request authorizes v1.1.13 and final
publication to GitHub and CurseForge.
Workflow `38547034451` published final GitHub release `release/v1.1.13` at
`9fece5e` and CurseForge accepted file `9171398`.

## 2026-10-11 — Resting indicator side

Add Left / Right placement for the Player-frame resting Z's in v1.1.12. Keep
Right as the upgrade-safe default. Mirror the horizontal offset when rendering
on the left so one saved spacing value produces symmetric corner placement.
Include the recognized setting in reset and global settings transfer.
On 2026-10-11 the user reported that build `23df736` tests fine and explicitly
authorized a final release to GitHub and CurseForge.
Workflow `38178412230` published final GitHub release `release/v1.1.12` at
`72bc275` and CurseForge accepted file `9139664`.

## 2026-10-08 — Retire FafnyirTools name formatting

The user reported that EllesmereUI now supports name formats on all frames and
requested **Build it**. Remove the FafnyirTools `UnitFrameNames` module,
Forever-only option, defaults, export/import schema, reset behavior and runtime
wrapper. Preserve existing legacy `unitFrameNames` SavedVariables as unknown
data during ordinary upgrades and settings transfers. EllesmereUI is the sole
owner of name formatting for v1.1.11.
On 2026-10-08 the user explicitly authorized **Push release**; publish v1.1.11
as a final GitHub and CurseForge release.

## 2026-10-06 — Retire all FafnyirTools XP ownership

Current task user request: EllesmereUI now provides quest XP, so remove our XP
bar option altogether. Retire the whole module and empty XP & Progression page,
including rested styling, quest overlays, defaults, migrations, events, exports
and diagnostics. Preserve legacy SavedVariables untouched. This supersedes the
previous FafnyirTools XP rendering and taxonomy requirements.
On 2026-10-06 user explicitly authorized **Publish v1.1.10 final** to GitHub
and CurseForge.

2026-10-05 public patch-note preference: omit “User confirmed” and testing
commentary from public notes. Keep verification evidence in internal records.


## 2026-10-05 — Native current XP gradient ownership

User requested retiring the duplicate current XP gradient after EllesmereUI added
native support (current task: “Do it.”). Remove FafnyirTools current gradient
controls, runtime writes, defaults, exports and diagnostic state. Preserve legacy
saved keys untouched. Keep rested gradient/colors/direction and completed Quest
XP independent, with Current / Quest / Rested ARTWORK layers 4/3/2. Initial test build stayed v1.1.8. On 2026-10-05 the user confirmed it
looks and tests fine and explicitly authorized **Publish v1.1.9 final** to
GitHub and CurseForge.


## XP layering revision

2026-10-04 release decision: after confirming test build `aa4b028`, user
explicitly selected **Publish v1.1.8 final** to GitHub and CurseForge.

2026-10-04, current XP layering task: user explicitly approved Current XP /
completed Quest XP / Rested XP from front to back so completed quest rewards
remain visible while rested XP fills the remaining bar. This supersedes the
v1.1.5 rested-over-quest decision. Use ARTWORK sublevels 4/3/2; preserve quest
geometry, saved settings and EllesmereUI border/text ownership.


## SharedMedia arrows and FafnyirMedia role artwork

2026-10-03, current feature task: user authorized a FafnyirTools target-arrow
selector under Unit Frames and adding FafnyirMedia role artwork. User clarified
role scope as **Party/Raid only for now**. Preserve native EUI settings and
artwork by default; apply runtime texture overrides without editing installed
EllesmereUI or FafnyirMedia. User subsequently reported all five FafnyirMedia images
registered as SharedMedia backgrounds: `- Arrow Glow`, `- Combat`, `- Tank`,
`- DPS`, `- Healer`. Consume those registrations directly; also support a
custom `targetarrow` category for external paired artwork. Combat-indicator
replacement is outside this request. Keep the current v1.1.6 development version.

2026-10-03 follow-up: user confirmed arrows work and requested role icons be
excluded from target-arrow choices. Filter background names for `arrow`; keep
dedicated `targetarrow` entries and existing Party/Raid role handling.

2026-10-03 release decision, current task: user explicitly selected
**Publish v1.1.7 final** because v1.1.6 already exists. Publish through the
configured GitHub workflow to GitHub and CurseForge.

## GitHub release automation

2026-10-03: releases may be built through the private repository's manually
triggered GitHub Actions workflow. The operator must confirm the TOC version and
choose Draft, Prerelease, or Final; Draft is the safe default. The workflow
reuses `tools/package.py`, creates `release/<version>`, uploads the ZIP and build
manifest, and refuses to overwrite an existing release tag. Offline automation
does not replace in-game validation.

2026-10-03: the same workflow also publishes the verified ZIP to CurseForge
project `1640881` for Prerelease and Final runs. Prerelease maps to CurseForge
Beta and Final maps to Release; Draft never uploads to CurseForge. The API token
is kept only in the `CURSEFORGE_API_TOKEN` GitHub Actions secret.

## Right-click self-cast event ownership

2026-10-02: remove FafnyirTools subscriptions to `ACTIONBAR_SLOT_CHANGED` and
`UPDATE_BINDINGS`. The secure `type2="action"`, `action2=nil` setup follows the
button's current action without rewrites. The former event path could enqueue
one 180-button refresh per high-frequency action-slot notification and was
reported to cause severe frame drops while modifier keys were held.

## Party and Raid name controls retired

2026-09-30: remove Party and Raid frame support from FafnyirTools First Name /
Last Name / Whole Name modes because EllesmereUI now provides those controls.
Keep the existing saved mode and main-unit-frame behavior. Party, Raid and
Nameplates must remain outside the FafnyirTools formatter.

## Damage Meter Icon History border

2026-09-28: add a dedicated persistent **Enable Icon Border** toggle under
FafnyirTools QoL for EllesmereUI Damage Meter Icon History. Keep it off by
default and pair it with a dropdown built from EllesmereUI's complete live
border registry; Pixels is the initial selection. This supersedes the first
inheritance-only trial and the subsequent fixed-Pixels/default-on trial.

## EllesmereUI-owned features retired

2026-09-28: remove FafnyirTools **Blizzard Bar Art** and **Unit Frame Sources**
because EllesmereUI now includes both capabilities. Remove their modules,
options, defaults, global export/import schema, reset synchronization and runtime
writes. Preserve old saved keys as unknown data during ordinary upgrades and do
not restore either feature without a new request.

## Package revision suffix

2026-09-28: use the standard seven-character abbreviated Git revision in future
package filenames. Build manifests continue to record the full commit revision
and archive SHA-256 digest.

## Retail flyout ownership

2026-09-28: adopt the user-supplied cleaner `FlyoutButtonMatch.lua`. The Retail
fix must not write Blizzard flyout button size, scale, anchors, icon or cooldown
geometry. It may manage EllesmereUI decorative borders and the native background,
and must restore tracked presentation when inactive. Forever remains untouched.

## Inventory search roadmap

2026-09-26: defer the proposed cross-character inventory search interface and
related inventory expansion to v2.0.0. The scope is substantial enough to need
its own development cycle, including asynchronous item-data loading, searchable
and sortable results, scrolling, cache-freshness reporting, and focused in-game
performance testing. Keep v1.1.5 available for a smaller, self-contained change.

## WoW Forever beta line

2026-09-20: prepare a separate Forever beta package without treating it as
runtime verified while Blizzard's SavedVariables bug remains. Preserve Retail
v1.1.3 and share source through runtime gates rather than duplicating the addon.
Use the interface range and EllesmereUI's `FOREVER_SV_BUG` contract; disable
reload-dependent writes while that flag is active.

## Source of truth

2026-08-27: the user authorized consolidating accessible history into a single local project, retaining old chats. Adopt the exact QuestXPFixed v1.1.2 they confirmed works. No addon behavior changes in this consolidation. Future changes must start from this source tree and carry a Git revision.

## Resolved conflicts

| Topic | Decision/evidence |
| --- | --- |
| Four source choices vs three | The Aug 27 **Add ToT and Focus frame sources** task explicitly removed the confusing “Use EllesmereUI Setting” choice for release. Keep only EllesmereUI/Blizzard Default/Hidden; legacy inherited data still resolves without writes. |
| Blanket aura block | Early v1.0.5 required EUI Unit Frames disabled. Aug 27 supersedes that: Blizzard Target skins may coexist with EUI Boss frames, based on effective Target source and session ownership. |
| XP reward API guesses | Several v1.1.0 experimental claims contradicted one another. Final working lineage and current confirmed fix use explicit quest-ID lookup. Do not restore failed quest-selection setter guards. |
| XP colors | Aug 24 explicit user values supersede early approximate purple/blue values and the reference addon's 50% rested alpha: current #5563FF → #C561FF; rested #4F8FFF 100%; quest #FF9600 100%. |
| Persistent Pet meaning | It is a summoned companion/battle pet, not “keep the combat pet frame visible.” Aug 23 user requested per-character choices and credit to Eiya; original WeakAura author attribution still needs verification. |
| Categories | v1.1.1 requested QoL / Unit Frames & Auras / Action Bars / XP & Progression / Bags & Inventory / Layouts / About. Later v1.1.2 explicitly groups Aura Skins under Unit Frames and action controls under Action Bars. Keep current layout during unrelated work; unresolved older category omissions are recorded separately. |
| Version | Keep v1.1.2 for current baseline; no automatic bump for consolidation. Use Git revision/hash to distinguish packages with the same addon version. |
| Claims of release/testing | Old assistant “released” or “passed” statements are historical reports, not proof. Source inventory, actual test outputs and explicit user confirmation are distinguished. No evidence here that this corrected ZIP was published externally. |

## Rejected or deferred experiments

- DataBroker display: user said they would never use it and wanted only useful tools (Aug 9 main conversation). Not in active source; do not re-add.
- Masque/Fafnyir skin port: user discarded the idea on Aug 20 and returned to v1.0.7. The archived Aug 20 v1.0.8 ZIP is an experiment, not the same lineage as the later Aug 23 v1.0.8 bar-art/flyout release. Never select a base by filename/version alone.
- Warband Mail recipient selector/class-color attempts: repeated failures in Aug 22 history; later Quest XP task explicitly excluded failed mail experiments. Existing inventory mail data structures do not imply this selector is implemented.
- Broad inventory/search ambitions and Focus aura styling are not proven shipped features; see OPEN_ITEMS.md.

## Extension rules retained from the user

Do not use EUI's logo or a confusingly similar logo; do not lead the addon name with EllesmereUI; do not join its core addon-list group. Own a distinct Fafnyir Tools options sidebar group instead of inserting into EUI Core/QoL/UI Reskin groups. An internal Fafnyir QoL page is permitted. Preserve the user's Fafnyirs Hoard/category and FafnyirMedia icon references. These are historical project requirements, not a fresh audit of upstream branding policy.

## 2026-09-08 — XP bar border Trial 1

Use one shared EllesmereUI-rendered outer border for the XP bar. Expose the
standard style, size, color and opacity controls under XP & Progression; size
zero disables the border. Do not place separate borders around the current,
rested or completed-quest segments. Keep addon version v1.1.2.

## 2026-09-09 — v1.1.3 global settings transfer

Start v1.1.3 with an allowlisted global-settings export/import format. Exclude
character selections, inventory/economy caches, and device-specific layouts.
Imported text must be parsed as data rather than executed, merge only recognized
fields, preserve unknown local data, create a pre-import backup, require user
confirmation, and reload after application.

The user accepted the stable Safe EllesmereUI Reset Defaults build as the
v1.1.3 release. Keep the withdrawn combined Reset/Disable All implementation
out of this release.


## 2026-08-27 — Full v1.1.2 request

User authorized restoring previously shipped features in this task. Companion
Pet/QoL and history omissions are now resolved. Adopt seven pages: About, QoL,
Unit Frames (source controls, Aura Skins, Resting), Action Bars, XP & Progression,
Bags & Inventory, Layouts. Preserve three source choices and all current behavior.
Retain prior v1.0.9/v1.1.1 credit to raine found in the recovered About source,
in addition to Eiya. Do not treat unimplemented inventory/Focus aura ambitions
as shipped features. No discarded experiments restored.

## 2026-08-27 — FullFixed accepted

User reported “All fixed.” on 2026-08-27 in task 01a04568-9348-7180-8adf-921ebcbdd3b7 after receiving FullFixed. This records user confirmation, not an exhaustive test matrix; client/EUI versions were not supplied.
Adopt source commit 0adfac04691d151a03cfcbf3dfed48b2e533f10f as the known working v1.1.2 baseline. Retain the exact FullFixed ZIP and fingerprint; leave prior artifacts and unfinished wishlist scope unchanged.

## 2026-09-01 — Pet Frame source

The user requested Pet Frame in the selective Unit Frame list. Use EllesmereUI's native `pet` source key with the established EllesmereUI / Blizzard Default / Hidden choices, reload prompt and inherited saved-value behavior. Keep v1.1.2; do not alter the confirmed FullFixed artifact.

## 2026-09-03 — Player aura ownership

The user confirmed that EllesmereUI controls the main Player buff/debuff frames. FafnyirTools Aura Skins must expose and apply Target-only controls and must not style Player aura frames. Preserve old SavedVariables without using them to take ownership back.

2026-10-03 filename correction: use the exact packaged ZIP basename
`Fafnyir_Tools_for_EllesmereUI_(version)_(commit).zip` for GitHub release titles
and CurseForge display names as well as uploaded filenames. The former friendly
display name obscured the correctly named artifact. The repair workflow changes
only existing release metadata; it does not rebuild or replace ZIPs.

## 2026-10-18 — BigWigs border dropdown refresh

Do not rebuild the EllesmereUI options page from the BigWigs Border Style
dropdown setter. EllesmereUI refreshes the dropdown caption and selected-row
state after the setter returns; rebuilding there recycles the widget before
that deferred refresh completes. The `fa7880a` page-rebuild attempt was rejected
after the user's screen recording showed the state still remained stale.
The subsequent `cd70a1f` test confirmed that merely leaving the native refresh
alone was insufficient. Capture the dropdown control returned through the
DualRow right region and call its supported `_refreshLabel` and `_ddRefresh`
hooks after the menu closes; do not refresh unrelated options widgets. That
`1fb292b` approach also failed in game and made the feature impossible to
re-enable after disabling. Supersede it with a 0.05-second post-control page
refresh, after the menu lifecycle has completed, and keep the enable switch
available even when BigWigs is not currently loaded.
In-game testing of `aef67fe` showed that the enable value did persist when
clicked back on, but the switch continued to look off until reload. Do not
rebuild the page from the toggle setter: refresh existing widget states there,
and reserve the delayed page repaint for Border Style selection.
The widget-state refresh in `6be5a79` also interfered with the switch visual.
Remove all external refreshes from the toggle setter and keep Border Style
selectable while the feature is off; this lets users choose the next style in
advance and leaves the toggle animation entirely under EllesmereUI ownership.
The issue still reproduced, leaving live `feature:Refresh()` as the common work
inside the affected toggle and dropdown setters. Supersede live application for
those two controls with the standard secure reload confirmation. Save the value
immediately, apply it on reload, and keep Content Spacing live-adjustable.
User confirmation on 2026-10-18: build `ee4fc67` works perfectly. Retain this
reload-applied design for the v1.1.17 release rather than restoring any of the
failed live-refresh approaches.

## 2026-10-18 — Click-only EllesmereUI Center Reticle

Add a default-off FafnyirTools QoL enhancement that gates EllesmereUI's enabled
Center Reticle to left/right mouse-button holds. Preserve EllesmereUI's native
saved preference and visual settings; do not copy or replace its cursor circle.
If the native Center Reticle is off, disable the FafnyirTools control with a
clear prerequisite tooltip. Include the setting in reset, global transfer and
privacy-safe diagnostics.
EllesmereUI's exported `_ECL_AceDB` is already narrowed to the cursor slice, so
read its native setting at `_ECL_AceDB.profile.reticle`; do not append another
`.cursor` level from the shared backing database's internal shape.
User confirmation on 2026-10-18: corrected build `de4f128` works perfectly and
the user explicitly likes the addition. Retain it in the v1.1.17 scope.

## 2026-11-01 — Optional standalone skin

Keep the Fafnyir standalone skin as the default, but allow the user to disable
it under About > Standalone Window. The disabled mode must restore the original
Blizzard-styled dialog frame, vertical sidebar and native Blizzard widgets after
a reload. Store this preference with the machine-local window settings so it is
not transferred globally, and never reset unrelated addon preferences when the
visual style changes.

The user subsequently requested **Push a release**. Because `release/v2.0.0`
already exists as a final immutable release, publish this tested patch as final
v2.0.1 through the configured GitHub/CurseForge workflow.
Workflow `41360473794` published final GitHub release `release/v2.0.1` from
`170cdce`; CurseForge accepted file `9400589`.

## 2026-11-03 — Conditional Minimap Button Collector test

Add a default-off FafnyirTools collector only when the separate
`EllesmereUIMinimap` addon is not loaded. EllesmereUI core alone must not hide
the feature. The initial test gathers eligible non-protected Button children
owned directly by Blizzard's Minimap into a five-column flyout behind one
draggable group button. Exclude Blizzard structural controls, Fafnyir's launcher
and protected/secret frames; apply enable/disable on reload. Transfer only the
enabled preference globally and keep button angle machine-local. Implement the
behavior independently and do not copy EllesmereUI Minimap source.

## 2026-11-04 — v2.0.2 release scope

Release the user-confirmed Fafnyirs Button Collector together with the completed
BigWigs taint guard as v2.0.2. Preserve the collector's internal settings keys
and every existing SavedVariable. The BigWigs scanner must skip secret anchors,
forbidden region enumeration, unsafe object types and failed frame enumeration
without scanning or modifying unrelated EllesmereUI frames. Full offline
validation is required; broader in-game BigWigs coverage remains documented.

## 2026-11-22 — Naowh Forever icon-border scope

Add one default-off, Forever-only QoL option that applies the selected
EllesmereUI border to Naowh Forever Food & Drink, Consumable, Gear Set, Trinket, Blessings
and Sleeping Bag icons. Do not include the PvP Flag or Naowh status bars in the
initial scope. Preserve Naowh's settings and secure attributes, avoid global
frame enumeration, and defer protected-frame cosmetic creation during combat.
The option requires both Naowh Forever and EllesmereUI; it is not a standalone
replacement border renderer.
Expose the same live border-style dropdown as Icon History and BigWigs. Pixels
remains the default with an exact 24-pixel edge; other styles retain their
EllesmereUI defaults.
Include only the active Fishing Pole Reminder from Naowh's pooled Gear
Reminders icons. Do not style the unrelated worn-gear or Argent Dawn reminder
icons, and refresh ownership when equipment or zone state changes.
Add a separate default-off Clickable Fishing Pole Reminder option. Use a secure
overlay created outside combat to cast the highest learned Fishing rank;
route Ctrl-click back to Naowh's existing
dismissal handler. No keybind or One-Key Fishing setting is required. Do not
copy Naowh's lure or gear-selection logic into Fafnyir Tools. Two click-through
attempts targeting Naowh's hidden secure button failed in game and are retired.
Per the user's follow-up, suppress the native Fishing Pole Reminder tooltip
while the clickable overlay is enabled; disabling the option restores Naowh's
original hover behavior without altering its scripts.
