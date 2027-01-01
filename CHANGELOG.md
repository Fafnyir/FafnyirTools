# Reconciled project changelog

## v2.0.8 — Naowh Forever reminder compatibility

- Fixed a WoW Forever issue where another Naowh gear reminder could inherit the fishing action or border after Ctrl-click dismissal or a layout preview.

## v2.0.7 — Retail 12.1.7 compatibility

- Added Retail 12.1.7 interface `120107` to the TOC.

## v2.0.6 — Permanent Companion Pet on WoW Forever

- Restored the default-off Permanent Companion Pet controls on WoW Forever,
  including preserved per-character choices and safety behavior.
- Made Forever companion and inventory event subscriptions coexist without
  changing EllesmereUI settings.

## v2.0.5 — Naowh Forever icon borders and clickable fishing

- Added a default-off WoW Forever option to apply the selected EllesmereUI border
  to Naowh Forever Food & Drink, Consumable, Gear Set, Trinket, Blessings and
  Sleeping Bag and Fishing Pole Reminder icons without changing Naowh settings
  or secure actions. Pixels
  remains the default with a 24-pixel edge.
- Added an optional secure click-through that lets the Fishing Pole Reminder
  use Naowh Forever's existing One-Key Fishing action while preserving its
  tooltip and Ctrl-click dismissal.
- Replaced the nonfunctional chained click with a direct secure cast of the
  character's highest known Fishing rank; no keybind is required.
- Suppressed the Fishing Pole Reminder tooltip while its clickable overlay is
  enabled; disabling the option restores Naowh's original tooltip.

## v2.0.4 — Forever Sleeping Bag forecast

- Added the Cozy Sleeping Bag's live 1–3% Well-Rested quest-XP bonus to the
  Forever Leveling Forecast and display its added XP explicitly.
- Kept Retail forecast behavior unchanged and added no new saved settings,
  events or polling.

## v2.0.3 — Forever ownership compatibility

- Place the Fafnyir Tools section at the top of EllesmereUI's sidebar, above
  other plugin and suite sections, including plugins that insert themselves
  later during `PLAYER_LOGIN`.
- Suppress Fafnyir's Forever inventory page, scanners, tooltip hooks and
  inventory events when EllesmereUI Bags is loaded or Naowh Forever's Alt Item
  Counts feature is active; existing Fafnyir inventory SavedVariables remain
  untouched.
- Suppress standalone XP presentation when Naowh Forever's QoL module and XP
  Bar are active.
- Suppress the standalone FPS display when Naowh Forever's Top Bar and FPS/MS
  readout are active.
- Added optional-dependency load ordering for EllesmereUI Bags and Naowh
  Forever so ownership is resolved before Fafnyir modules register.

## v2.0.2 — Button Collector and BigWigs safety

- Added the default-off Fafnyirs Button Collector test when EllesmereUI Minimap
  is not loaded: one draggable group button opens eligible third-party minimap
  buttons in a grid, excludes protected/Blizzard controls, and supports rescan.
- Expanded collection to MinimapCluster and LibDBIcon registrations, restored
  collected-button alpha/scale when opened, and replaced the temporary grid
  glyph with the bundled Fafnyir dragon logo.
- Raised collected buttons above the flyout background and excluded Retail's
  clock button from the addon-button grid.
- Lowered the flyout backdrop beneath fixed-strata minimap buttons that ignore
  attempts to raise their own rendering level.
- Moved the collector flyout to the left of the minimap so it no longer opens
  over the Objective Tracker below the minimap.
- Anchored the flyout to the movable collector button itself, allowing its
  saved position around the minimap to carry the panel with it.
- Renamed the user-facing feature to Fafnyirs Button Collector without changing
  its internal setting key or existing SavedVariables.
- Fixed BigWigs message-icon discovery comparing protected secret anchor names
  found on unrelated EllesmereUI frames; secret anchors are now skipped before
  any tainted string comparison.
- Guarded region enumeration, object-type inspection and global frame scanning
  so unrelated forbidden frames are skipped without aborting BigWigs styling.

## v2.0.1 — Optional standalone window skin

- Added a saved Fafnyir Skin toggle under About > Standalone Window. Disabling
  it restores the original Blizzard dialog frame, vertical navigation and
  native Blizzard controls after a reload; custom feature settings are
  unaffected.
- Added bounded bottom-right resizing to the native standalone settings window.
- Made scroll content and three-column option rows follow the resized width.
- Saved window dimensions per installation and excluded them from global
  settings transfer.
- Added an About-page control to restore the original 920×620 window size.
- Added complete first-pass Simplified and Traditional Chinese strings for the
  new controls pending fluent review.
- Restored the branded addon-list icon using FafnyirTools' bundled logo so it
  remains available without the optional FafnyirMedia addon.
- Tightened standalone text-only rows from 58 to 44 units and vertically
  centered their labels; interactive control rows retain their original height.
- Added standalone-only XP & Progression controls for native current/rested
  gradients and completed Quest XP, while leaving EllesmereUI full ownership
  whenever it is installed.
- Preserved the established #5563FF→#C561FF, #4F8FFF and #FF9600 defaults and
  restored current/rested/Quest layer ordering on Blizzard Experience bars.
- Masked custom current, rested and Quest XP textures with Blizzard's native
  track shape so solid gradients retain the correct end-cap bounds.
- Use the fully opaque native fill atlas—not the translucent background atlas—
  as the mask source so custom colors retain their configured opacity.
- Replaced the ambiguous cumulative Blizzard rested texture with an explicit
  rested segment beginning at current XP, above Quest XP and below current XP.
- Reapplied custom textures synchronously in Blizzard's update cycle to remove
  one-frame native/custom flicker; the unsuccessful tick-hiding trial was removed.

## v2.0.0 — Standalone release

- Made EllesmereUI and FafnyirMedia optional rather than required dependencies.
- Added a native movable settings window opened with `/faftools` when
  EllesmereUI is not installed.
- Added default-off controls to reposition Blizzard's native resting icon or
  hide it at effective maximum level, with native anchor restoration.
- Standalone mode provides About/diagnostics, global settings transfer,
  Leveling Forecast, Device Layout, native action-bar right-click self-cast,
  Retail companion-pet persistence, and Forever inventory tracking.
- Installing EllesmereUI continues to use its native options integration and
  restores the complete EllesmereUI-specific feature set.
- EllesmereUI-only features are deliberately hidden in standalone mode rather
  than being applied to unrelated Blizzard frames.
- Added first-pass Simplified and Traditional Chinese strings for the new mode;
  fluent review and in-game testing remain pending.
- Skinned the native standalone window and its controls with the Fafnyir color
  palette, compact sizing and pixel borders. The current typography uses
  FafnyirMedia's `- THE BOLD FONT` for interface emphasis and `- THE FONT` for
  body copy, with safe Blizzard-font fallbacks.
- Restored the two-color Fafnyir Tools title using separate font strings so the
  header remains visible with custom SharedMedia fonts.
- Set the restored standalone header title in all caps: `FAFNYIR TOOLS`.
- Adjusted the standalone skin to a 90%-opaque `#0C0D0F` window background
  with fully transparent `#131417` row/header surfaces.
- Fixed standalone slider values being anchored below their rows; numeric
  feedback now stays vertically centered beside each slider.
- Added explicit horizontal slider thumbs and live numeric value feedback to
  standalone controls.
- Added one compact Native Resting row containing Horizontal, Vertical and
  Reset controls, with a practical +/-25 range and double-click-to-zero.
- Fixed standalone active-tab rendering by selecting the clicked button's own
  underline directly; added click-level regression coverage for QoL versus About.
- Explicitly anchored each tab underline to its owning button to correct QoL's
  remaining missing indicator.
- Replaced unreliable tab underline textures with higher-frame-level child
  frames and added purple active-tab text.
- Removed an unsupported Slider `OnDoubleClick` handler that aborted QoL page
  construction; Vertical, Reset and tab-state finalization can now run.
- Updated standalone tooltip text calls for the current client API and protected
  page construction so future builder errors are reported without stale tabs.
- Extended Native Resting Horizontal Offset to -25 through +140; Vertical
  remains -25 through +25.
- Added a Reload Now/Later confirmation when Native Resting Controls changes
  from disabled to enabled.
- Final release authorized by the user on 2026-10-31 after local testing and
  complete offline validation.
- Consolidated the author's legacy HideTargetRepColor, FPSDisplay and
  NicerDamage addons into standalone mode without duplicating the existing
  Target/Focus status-texture implementation.
- Added a default-off movable FPS/world-latency display with font size, saved
  local position, reset control and `/fpsdisplay` shortcut.
- Added a default-off Nicer Damage font toggle using the original bundled
  Luckiest Guy font and a Reload Now/Later confirmation.
- Added first-pass Simplified and Traditional Chinese text for both new QoL
  sections; fluent review and in-game testing remain pending.
- Added a default-off standalone option to hide Blizzard's default unit-tooltip
  health bar with immediate restoration and taint-safe alpha handling.
- Added default-off Mouseover Action Bars controls to the Action Bars page for
  Blizzard's primary, multi, Pet and Stance bars, including faded opacity and
  immediate full-opacity restoration when disabled.
- Added individual saved choices for Action Bars 1–8, Pet Bar and Stance Bar,
  plus Reload Now/Later confirmation when the master feature is enabled.
- Added Micro Menu and Bag Bar as individual mouseover groups.
- Added a standalone minimap button that toggles Fafnyir Tools on left-click
  and saves its position when dragged around the minimap edge.
- Replaced the minimap button's temporary gear icon with the supplied Fafnyir
  dragon logo in a WoW-safe alpha-enabled TGA texture.

## v1.1.20 — Leveling Forecast refresh

- Added a **Refresh Leveling Forecast** button under the existing forecast.
- Refreshing rebuilds the current options page and immediately recalculates
  current XP, completed quests, adjusted quest XP, effective bonuses, and the
  projected post-turn-in level without closing the page.
- Kept the forecast read-only: no XP-bar ownership, quest/XP event listeners,
  saved settings, or background polling were added.
- Added first-pass Simplified and Traditional Chinese strings pending Yilang's
  review.
- User in-game testing of build `2184a77` passed on 2026-10-31.

## v1.1.19 — EllesmereUI ownership cleanup

- Retired the Fafnyir Tools Retail Flyout Fix because EllesmereUI now owns the
  complete spell-flyout presentation.
- On Retail, delegated offline character inventory and item-count tooltips to
  EllesmereUI Bags. Fafnyir Tools inventory tracking remains available on WoW
  Forever, where the matching EllesmereUI implementation is absent.
- On WoW Forever, delegated persistent companion-pet summoning to EllesmereUI
  Forever Essentials. The Fafnyir Tools companion feature remains available on
  Retail, where EllesmereUI does not provide that replacement.
- Preserved all legacy Fafnyir Tools SavedVariables as dormant data; ordinary
  upgrades do not erase prior flyout, inventory, or companion preferences.
- Removed inactive client-specific event subscriptions and diagnostics entries.
- User in-game testing completed without errors on 2026-10-30.

## v1.1.18 — Chinese localization completion

- Integrated Yilang's reviewed Simplified and Traditional Chinese translations
  for all 12 Leveling Forecast strings, bringing both locales to full 187-key
  coverage.
- Integrated Yilang's returned wording for all 11 v1.1.17 BigWigs Border,
  Content Spacing, and click-only Center Reticle strings.
- Completed reviewed `zhCN` and `zhTW` coverage for all 187 current interface
  keys without changing feature behavior, defaults, or saved settings.

## v1.1.17 — BigWigs Border test

- Added a default-off QoL toggle that applies any current EllesmereUI border to
  BigWigs timer bars, attached spell icons, and message icons; Pixels remains
  the default.
- Uses BigWigs' public bar-created and emphasized messages, changes no BigWigs
  profile values, and leaves BigWigs nameplate icons under native control.
- Added a saved 0–10 pixel timer-bar offset that leaves attached spell icons
  and their indicators in place; zero preserves BigWigs geometry.
- The same spacing control separates normal message icons from message text.
- Included first-pass `zhCN` and `zhTW` translations marked for fluent review.

## v1.1.16 — Leveling Forecast to 90

- Extended the completed-quest projection across the current Midnight XP curve
  through level 90, including the percentage reached within the final projected
  level.
- Keeps `UnitXPMax()` authoritative for the current level and uses the future
  table only when the live value matches, falling back to the existing
  one-level overflow result after a client XP rebalance.
- Shows maximum level when the available quest XP would reach level 90.
- Moved the two explanatory messages onto separate full-width rows to prevent
  overlap in the QoL panel.
- Retains read-only behavior and EllesmereUI XP-bar ownership.

## v1.1.15 — Leveling Forecast

- Added a read-only **Leveling Forecast** section under QoL.
- Shows current progress, completed quests ready to turn in, their adjusted XP,
  the effective quest-XP bonus derived from Blizzard's adjusted/base values,
  and projected progress after turn-ins.
- Gives an exact projection within the current level. When rewards cross the
  next boundary, reports the next level plus XP overflow rather than pretending
  to know later levels' changing XP requirements.
- Uses no XP-bar textures, hooks, events, settings, exports or runtime writes;
  EllesmereUI retains complete XP-bar ownership. Reopen the page to refresh.
- New forecast text falls back to English until reviewed `zhCN` and `zhTW`
  translations are supplied.

## v1.1.14 — Chinese localization

- Added English fallback plus complete volunteer-provided Simplified Chinese
  (`zhCN`) and Traditional Chinese (`zhTW`) locale files for 164 interface
  strings.
- Localized active page names, controls, tooltips, dialogs, dropdown choices,
  chat feedback and inventory tooltip labels while keeping saved values and
  runtime identifiers language-neutral.
- Added automated locale parity, fallback, formatting and TOC-order coverage.
- Kept About changelog history, credits, diagnostics and untranslated dynamic
  sentences in English pending a reviewed follow-up.
- Thanked and credited volunteer translator **Yilang** for the complete Chinese
  translation and subsequent wording refinements.
- Removed the unsuccessful developer locale override from the release.

## v1.1.13 — Retail 12.1.5 compatibility

- Added Retail interface 120105 to match the current supported EllesmereUI TOC.
- No runtime behavior or saved settings changed.

## v1.1.12 — Resting indicator placement

- Added a Left / Right placement option for the resting Z's on the Player frame.
- Kept Right as the upgrade-safe default and mirrored the horizontal offset so
  switching sides preserves matching corner spacing.
- Included the new setting in reset and global settings transfer behavior.

## v1.1.11 — Native name-format ownership

- Removed First Name / Last Name / Whole Name controls and runtime formatting
  now provided by EllesmereUI on all frames.
- Preserved legacy saved name-format data during ordinary upgrades and settings
  transfers.

## v1.1.10 — Native XP bar ownership

- Remove the XP & Progression page and remaining XP bar enhancements now provided by EllesmereUI.
- Preserve legacy saved XP settings during upgrades.


## v1.1.9 — Native current XP gradient ownership

- Retire duplicate current XP gradient controls and styling in favor of EllesmereUI.
- Keep independent rested gradient controls and completed Quest XP layering.
- Preserve legacy saved current-gradient choices without exporting or applying them.


## v1.1.8 — XP layer order

- Moved completed Quest XP above Rested XP and below Current XP so completed
  quest rewards remain visible when rested XP overlaps them. Offline checks
  pass; user confirmed the improved appearance on 2026-10-04.


## v1.1.7 — SharedMedia arrows and role icons

- Added a SharedMedia Nameplate Target Arrow selector under Unit Frames,
  including FafnyirMedia Glow artwork and native-style fallback. Non-arrow
  backgrounds such as role/combat icons are excluded from the selector.
- Added optional FafnyirMedia Tank/Healer/DPS artwork for Party and Raid role
  icons. Both controls default to EllesmereUI artwork and preserve native
  visibility, sizing and positioning; settings participate in global transfer.
## v1.1.6 — support diagnostics

- Added **Copy Diagnostics** to the About page.
- Reports addon, client, interface, dependency, options, SavedVariables
  compatibility and enabled-feature state in a copyable support report.
- Excludes character names, realm, account information and raw SavedVariables.
- Falls back to chat output if EllesmereUI's copy popup is unavailable.

## v1.1.5 — cleanup

- Removed Blizzard Bar Art options and runtime handling now provided by EllesmereUI.
- Removed Unit Frame Sources options and runtime handling now provided by EllesmereUI.
  Legacy saved keys remain untouched during ordinary upgrades.
- Removed Party and Raid frame handling from FafnyirTools First/Last/Whole Name
  modes now that EllesmereUI owns those frames' name controls. The option remains
  available for EllesmereUI main unit frames and keeps existing saved choices.
- Added FafnyirMedia as a required dependency alongside EllesmereUI.
- Removed the XP Bar border controls after EllesmereUI added native support.
  Existing legacy FafnyirTools border keys are left untouched but are no longer
  applied, reset, displayed, or included in new global exports.
- Removed the three-zone XP Bar text override after EllesmereUI added the same
  layout natively. The legacy saved toggle is left untouched for downgrade
  safety but is no longer applied, reset, displayed, or exported.
- Corrected XP overlay layering so current XP renders on top, Rested XP renders
  second, and completed Quest XP remains behind both instead of covering Rested XP.
- Limited Flyout Fix to Retail. WoW Forever now uses EllesmereUI's native
  flyout handling, so FafnyirTools does not show the option, install hooks, or
  alter flyout buttons there; the saved Retail preference is preserved.
- Reworked the Retail Flyout Fix to preserve Blizzard's native pooled-button
  geometry and background while fitting only EllesmereUI's selected border.
  Tracked native texture and border presentation is restored when inactive.
- Prevented inactive pooled flyout buttons from being shown again when a
  shorter flyout reuses children from a previously longer menu.
- Removed unnecessary `ACTIONBAR_SLOT_CHANGED` and `UPDATE_BINDINGS` refreshes
  from Right-Click Self Cast. The former can fire at high frequency from
  assisted-combat and conditional-action churn, and each event previously
  scheduled another scan of up to 180 buttons. Secure `type2="action"`
  attributes already follow paging and slot changes without those rewrites.
- Added a default-off **Enable Icon Border** option under FafnyirTools QoL for
  EllesmereUI Damage Meter Icon History. The adjacent Border Style dropdown is
  built from EllesmereUI's live border registry, so all current and future
  registered styles are available. Pixels remains the initial selected style.
- Fixed saved Icon History borders not appearing after reload by synchronizing
  with EllesmereUI's delayed icon-pool creation and strip show cycle.
- Hidden the Forever-only Volumetric Fog option because Blizzard now restores
  the client setting immediately after addons change it.
- Stopped applying or repeatedly reapplying the unsupported `volumeFog` console
  setting while retaining its saved-data shape for upgrade compatibility.
- No new headline feature was added; this release is intentionally limited to
  compatibility cleanup and regression fixes.

## v1.1.4 — WoW Forever beta compatibility

User confirmed build `1aae4fe` working in game on 2026-09-26.

- Added an optional three-zone XP text layout with Level at left, current/max
  plus percentage at center, and rested XP percentage at right.
- Added the missing Blizzard-style Focus reaction-header toggle using
  EllesmereUI's existing Focus setting and refresh path.
- Added a Forever-only First Name / Last Name / Whole Name display option for
  surname-bearing characters on EllesmereUI main, Party, and Raid frames while
  leaving Nameplates unchanged.
- Added confirmed per-character removal and Reset All Characters controls for
  inventory tracking while preserving warband and guild caches.
- Linked the central Blizzard action-bar background and both side griffons to
  the existing Blizzard Bar Art toggle without exposing Blizzard's hidden
  end-cap editing panel.
- Fixed reload confirmations on Forever by using EllesmereUI's secure
  `reload = true` popup contract instead of calling protected `ReloadUI()`
  from an ordinary addon callback.
- Made Blizzard Bar Art reacquire and restore its native artwork after paging,
  specialization, vehicle, zone, combat, and Edit Mode transitions.
- Added a per-installation Art Scale control because the required visual
  calibration can vary between machines; global exports omit this value.
- Added Forever interface 16001 support and runtime detection.
- Replaced the Resting level-90 constant with client max-level APIs.
- Added current Pet Journal owned-ID enumeration with its legacy fallback.
- Guarded reload-dependent source/import/reset operations while EllesmereUI
  reports the Forever beta SavedVariables persistence defect.
- Added offline compatibility coverage and a pending in-game test matrix.
- Added a Forever-only Volumetric Fog toggle backed by the persistent client
  `volumeFog` console setting.
- Store the fog preference in FafnyirTools and reapply it after login and world
  changes because Forever can overwrite the graphics state.

## 2026-09-09 — v1.1.3 global settings transfer

User accepted the stable Safe EllesmereUI Reset Defaults build as v1.1.3.

- Added versioned, validated export/import for recognized global preferences.
- Excluded character selections, inventory/economy caches, and device layouts.
- Added confirmation, pre-import rollback data, and reload-on-import behavior.
- Moved Global Settings to the top of the About page.
- Synchronize imported Unit Frame sources into EllesmereUI before reload, avoiding a second reload.
- Withdrew and fully reverted the Reset/Disable All trial after repeated disconnects in user testing.
- Restored EllesmereUI as all six Unit Frame reset defaults using a staged, source-only synchronization after normal reset refreshes complete.

## 2026-09-08 — v1.1.2 XP bar border Trial 1

- Added EllesmereUI-native style, size, color and opacity controls for one shared XP bar border.
- Reused the XP bar's native outer border host to avoid a doubled, inset outline.
- Raised the shared border host above the XP fill so textured styles remain visible.
- Use EllesmereUI's built-in texture offsets instead of an unregistered data-bar profile.
- User-confirmed the final XP border alignment in game on 2026-09-08.

This file reconstructs the development history from the identified chats and source packages. It does not assert external publication. Original package notes remain untouched.

## 2026-09-03 — v1.1.2 Target-only Aura Skins options

- Removed Player/main buff and debuff controls from FafnyirTools; EllesmereUI remains their sole owner.
- Kept and explicitly labeled Target size, zoom, duration text/format, text size, filters and border controls.

## 2026-09-03 — v1.1.2 Aura option clarification

- Reverted the Target size/zoom repair attempts after the user confirmed Target controls already work.
- Renamed the main Player aura size/expand controls and marked shared Player/Target zoom and text controls to prevent confusion.

## 2026-09-01 — v1.1.2 Pet Frame source control

- Added Pet Frame to selective Unit Frame sources using EllesmereUI's native source API.
- Preserved existing SavedVariables with an inherited default and retained EllesmereUI / Blizzard Default / Hidden choices plus reload behavior.

## 2026-08-27 — Consolidated v1.1.2 feature restoration

- Restored Permanent Companion Pet and QoL with per-character settings and safety/event integration.
- Migrated older Quest XP preference names only when new keys are missing.
- Consolidated seven options pages; moved Resting under Unit Frames and updated slash navigation.
- Restored missing About history/credits; measured wrapped text height.
- Added companion/event/migration/real-page tests; all combined offline checks pass.
- Kept XP/aura/source/action behavior and version; user confirmed “All fixed.” on 2026-08-27 (see docs/CURRENT_STATE.md).

## 2026-08-27 — Repository consolidation (addon still v1.1.2)

- Adopted the user-confirmed QuestXPFixed ZIP as the authoritative, unchanged source.
- Added durable feature requirements, decisions, omission tracking, history snapshots and prior-build fingerprints.
- Consolidated XP, aura/source and options regressions into one verification command.
- Added clean-tree packaging with Git revision and SHA-256 manifest.
- Recorded missing Companion Pet/QoL and incomplete inventory scope instead of silently merging them.

## v1.1.2 — Selective Unit Frames and Quest XP repair

- Player, Target, ToT, Focus, Boss source controls; native API and reload prompt.
- Three source choices; legacy inherited choices display the effective source without migration writes.
- Blizzard Target aura skins coexist with other EUI frames; six icons per row.
- Action Bars groups self-cast, bar art and flyout fix; Aura Skins under Unit Frames.
- Repaired lost Quest XP, restored intended defaults and preserved saved settings.
- Persistent Companion Pet from v1.1.1 is not included in this lineage; tracked as an omission.

## v1.1.1 — Options organization

- Seven Fafnyir-owned categories; Companion Pet under QoL; retained v1.1.0 XP work.
- User reported “tests perfect.” Parts of this organization did not carry into v1.1.2.

## v1.1.0 — Quest XP

- Added completed-quest XP overlay, toggle/color, event updates and intended color defaults.
- Initial lookup/layering attempts failed; final build received user confirmation and temporary diagnostics were removed.

## v1.0.9 — Companion Pet

- Persistent companion summoning; specific/random favorite modes.
- Per-character mode/name selections; user reported it worked.
- Credit Eiya for the idea; original WeakAura designer attribution not established.

## v1.0.8 — Bar art and flyouts (Aug 23 lineage)

- Restored/scaled/aligned native artwork to EUI Bar 1 with toggle.
- Flyout buttons inherit parent border style; Flyout Fix toggle.
- Temporary UI Tweaks grouping later superseded.
- The different Aug 20 v1.0.8 Masque experiment was discarded; do not confuse the packages.

## v1.0.7

- AuraKit-based Blizzard Target aura handling, independent size and filtering.
- Automatic Target/Focus status texture hiding.

## v1.0.6

- Per-installation Edit Mode defaults, specialization overrides and short login message.

## v1.0.5

- Blizzard aura skinning and reload prompt; right-click self-cast compatibility.
- Removed redundant tooltip addon header. Early blanket EUI aura lockout later superseded.

## v1.0.4

- Class-colored inventory names; “Envisioned by Fafnyir” credit.

## v1.0.3

- About/version/history/support UI and inventory cache/tooltip foundation.

## v1.0.2

- XP gradient flickering and rested-white restoration fixes.

## v1.0.1

- XP/rested gradients, directions and color controls.

## v1.0.0

- Resting indicator, right-click self cast and independent EUI integration.
