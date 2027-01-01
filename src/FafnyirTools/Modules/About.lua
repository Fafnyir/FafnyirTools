local ADDON_NAME, ns = ...
local function T(key, ...) return ns.Text and ns:Text(key, ...) or key end

local feature = {
    key = "About",
    page = T("CORE.ABOUT"),
    searchTerms = {"about","version","diagnostics","debug","copy","changelog","credits","patreon","support"},
}

ns:RegisterFeature(feature.key, feature)

local VERSION = "v2.0.8"
local PATREON_URL = "https://www.patreon.com/cw/fafnyir"

local CHANGELOG = {
    { version = "v2.0.8", lines = {
        "Fixed fishing clicks and borders carrying over to other Naowh reminders after dismissal or layout previews.",
    } },
    { version = "v2.0.7", lines = {
        "Added Retail 12.1.7 interface compatibility.",
    } },
    { version = "v2.0.6", lines = {
        "Restored Permanent Companion Pet on WoW Forever with saved per-character choices.",
        "Added the EllesmereUI Auto Summon Pet menu path to the companion toggle tooltip.",
    } },
    { version = "v2.0.5", lines = {
        "Added selectable EllesmereUI borders to supported Naowh Forever icon bars and reminders.",
        "Pixels remains the default with a 24-pixel edge; other styles use their EllesmereUI defaults.",
        "Added an optional clickable Fishing Pole Reminder that securely casts the highest known Fishing rank.",
        "Clickable fishing suppresses the reminder tooltip while enabled and retains Ctrl-click dismissal.",
    }},
    { version = "v2.0.4", lines = {
        "Added the Cozy Sleeping Bag's live Well-Rested XP bonus to the Forever Leveling Forecast.",
        "The forecast now shows the detected 1–3% bonus and added completed-quest XP.",
        "Kept Retail behavior unchanged with no new settings, events, or polling.",
    }},
    { version = "v2.0.3", lines = {
        "Added Naowh Forever ownership gates for standalone XP, FPS, and inventory tracking.",
        "Fafnyir inventory now yields to EllesmereUI Bags or active Naowh Alt Item Counts without deleting saved caches.",
        "Placed the Fafnyir Tools section above NaowhUI and EllesmereUI's native sidebar sections.",
    }},
    { version = "v2.0.2", lines = {
        "Added the default-off Fafnyirs Button Collector when EllesmereUI Minimap is not loaded.",
        "Collector buttons now render reliably in a button-anchored flyout using the Fafnyir dragon logo.",
        "Hardened BigWigs message-icon discovery against secret anchors and forbidden unrelated frames.",
    }},
    { version = "v2.0.1", lines = {
        "Added a saved Fafnyir Skin toggle to the standalone window settings.",
        "Disabling the skin restores the original Blizzard-styled window and native controls after reload.",
        "Preserved all feature settings and kept the visual preference local to each installation.",
    }},
    { version = "v2.0.0", lines = {
        "Made EllesmereUI and FafnyirMedia optional dependencies.",
        "Added a native standalone settings window for portable features.",
        "Added optional position and max-level controls for Blizzard's native resting icon.",
        "Integrated the legacy FPS Display and Nicer Damage addons as optional standalone features.",
        "Preserved Hide Target Rep Color through the existing Target and Focus status-texture handler.",
        "Added an optional standalone control to hide Blizzard's default tooltip health bar.",
        "Added optional mouseover visibility for Blizzard's default action bars.",
        "Added a draggable standalone minimap button for opening Fafnyir Tools.",
        "Added saved, bounded resizing and a reset control for the standalone settings window.",
        "Added standalone native XP, Rested XP, and completed Quest XP controls.",
        "Added an optional Fafnyir skin; disabling it restores the original Blizzard-styled standalone window after reload.",
        "EllesmereUI-specific enhancements remain available when EllesmereUI is installed.",
    }},
    { version = "v1.1.20", lines = {
        "Added an in-place Refresh button to Leveling Forecast.",
        "Refresh recalculates current XP, completed quests, bonuses, and projected progress without reopening the page.",
    }},
    { version = "v1.1.19", lines = {
        "Retired the Flyout Fix now owned by EllesmereUI.",
        "Delegated Retail inventory tracking and tooltips to EllesmereUI Bags.",
        "Delegated Forever companion-pet persistence to EllesmereUI Forever Essentials.",
        "Preserved legacy Fafnyir Tools settings as dormant upgrade data.",
    }},
    { version = "v1.1.18", lines = {
        "Completed reviewed Simplified and Traditional Chinese coverage for all 187 current interface strings.",
        "Integrated Yilang's Leveling Forecast, BigWigs Border, Content Spacing, and Center Reticle wording.",
        "No feature behavior, defaults, or saved settings changed.",
    }},
    { version = "v1.1.17", lines = {
        "Added an optional EllesmereUI border to BigWigs timer bars, attached spell icons, and message icons.",
        "Added a saved timer-bar offset that leaves spell icons and their indicators in place.",
        "The same spacing control separates normal message icons from their text.",
        "Border Style offers the complete current EllesmereUI border list; Pixels remains the default.",
        "The feature is disabled by default and does not change BigWigs profiles or nameplate icons.",
        "Added an optional click-only mode for EllesmereUI's Center Reticle.",
        "Included first-pass Simplified and Traditional Chinese text pending Yilang's review.",
    }},
    { version = "v1.1.16", lines = {
        "Extended Leveling Forecast projections through level 90.",
        "Fixed overlapping forecast guidance text.",
    } },
    { version = "v1.1.15", lines = {
        "Added a read-only Leveling Forecast under QoL.",
        "Estimate completed quest XP, effective bonuses, and progress after turn-ins.",
    } },
    { version = "v1.1.14", lines = {
        "Added Simplified and Traditional Chinese localization.",
        "Thank you to Yilang for translating and refining the Chinese text.",
    } },
    { version = "v1.1.13", lines = {
        "Added Retail 12.1.5 interface compatibility metadata.",
        "No feature behavior or saved settings changed.",
    } },
    { version = "v1.1.12", lines = {
        "Added Left and Right placement for the Resting Indicator.",
        "Mirror horizontal spacing when switching Player frame corners.",
    } },
    { version = "v1.1.11", lines = {
        "Removed name-format controls now provided by EllesmereUI on all frames.",
        "Preserved legacy saved name-format settings during upgrades.",
    } },
    { version = "v1.1.10", lines = {
        "Removed XP & Progression controls now provided by EllesmereUI.",
        "Preserved legacy saved XP settings during upgrades.",
    } },
    { version = "v1.1.9", lines = {
        "Use EllesmereUI native current XP gradient controls.",
        "Keep independent rested XP gradients and completed Quest XP.",
        "Preserve legacy saved current-gradient settings.",
    } },
    { version = "v1.1.8", lines = {
        "Show completed Quest XP above Rested XP and below Current XP.",
        "Keep quest rewards visible when rested XP overlaps them.",
    } },
    { version = "v1.1.7", lines = {
        "Added SharedMedia nameplate target arrows under Unit Frames.",
        "Added optional FafnyirMedia Party and Raid role icons.",
        "Excluded role and combat artwork from target-arrow choices.",
    } },
    { version = "v1.1.6", lines = {
        "Added a privacy-safe Copy Diagnostics report to the About page.",
        "Reports client, dependency, options and enabled-feature state for support requests.",
    }},
    { version = "v1.1.5", lines = {
        "Cleanup release for WoW Forever and EllesmereUI compatibility.",
        "Removed Blizzard Bar Art controls now provided by EllesmereUI.",
        "Removed Unit Frame Sources controls now provided by EllesmereUI.",
        "Removed Party and Raid handling from name display options now provided by EllesmereUI.",
        "Added FafnyirMedia as a required dependency.",
        "Removed XP Bar border controls now provided by EllesmereUI.",
        "Removed XP Bar text overrides now provided by EllesmereUI.",
        "Fixed XP layering so Quest XP remains behind Rested and current XP.",
        "Limited Flyout Fix to Retail; Forever now uses EllesmereUI natively.",
        "Reworked Retail flyouts to preserve native geometry while fitting EllesmereUI borders.",
        "Prevented stale pooled flyout buttons from reappearing in shorter menus.",
        "Removed high-frequency action-slot and binding refreshes from Right-Click Self Cast.",
        "Added optional EllesmereUI border styles for Damage Meter Icon History.",
        "Fixed saved Icon History borders not appearing automatically after reload.",
        "Hidden the Volumetric Fog control after Blizzard made the setting non-persistent.",
        "Stopped reapplying the unsupported volumeFog console setting.",
    }},
    { version = "v1.1.4", lines = {
        "Added guarded WoW Forever beta compatibility.",
        "Added a Forever-only Volumetric Fog toggle under QoL.",
        "The fog choice is reapplied after login and world changes so the client cannot silently restore it.",
        "Made Blizzard Bar Art recover after action-bar state and layout transitions.",
        "Added a per-installation Art Scale adjustment for differing UI scale setups.",
        "Fixed reload confirmation buttons on WoW Forever.",
    }},
    { version = "v1.1.3", lines = {
        "Added global settings export and import with validation and rollback backup.",
        "Excluded per-character data, inventory caches, and device-specific layouts from transfers.",
    }},
    { version = "v1.1.2", lines = {
        "Limited Aura Skins controls to Target; EllesmereUI owns Player buffs and debuffs.",
        "Added Pet Frame to selective Unit Frame source controls.",
        "Added Player, Target, Target of Target, Focus, and Boss frame source controls.",
        "Choose EllesmereUI, Blizzard Default, or Hidden; source changes require a reload.",
        "Existing inherited choices display the effective EllesmereUI frame source.",
        "Moved Aura Skins into Unit Frames and grouped action controls under Action Bars.",
        "Restored Blizzard Bar Art and Flyout Fix controls.",
        "Enabled Aura Skins for Blizzard Target frames while other EUI frames remain active.",
        "Target buffs and debuffs wrap after six icons per row.",
        "Restored Permanent Companion Pet with per-character choices under QoL.",
        "Restored completed Quest XP overlay, toggle and color controls.",
        "Preserved legacy Quest XP settings and all existing custom colors.",
        "Consolidated Resting under Unit Frames, with XP & Progression and Layouts pages.",
    }},
    { version = "v1.1.1", lines = {
        "Reorganized options into dedicated Fafnyir Tools categories.",
        "Moved Permanent Companion Pet to the new Fafnyir Tools QoL section.",
    }},
    { version = "v1.1.0", lines = {
        "Updated the default XP gradient to #5563FF through #C561FF.",
        "Updated the default Rested XP color to #4F8FFF at full opacity.",
        "Added a configurable #FF9600 overlay for XP from completed quests in the quest log.",
        "Added Quest XP updates for login, world entry, quest-log changes, and XP changes.",
        "Quest XP automatically hides at maximum level or when no completed quest XP is available.",
    }},
    { version = "v1.0.9", lines = {
        "Added Permanent Companion Pet controls to UI Tweaks.",
        "Permanent Companion Pet idea by Eiya (twitch.tv/eiya).",
        "Based on the original Permanent Companion Pet WeakAura by raine (wago.io/3It1XU72A).",
        "Supports a random favorite pet or a specific species/custom pet name.",
        "Stores pet choice and specific pet name separately for each character.",
        "Avoids summoning while mounted, stealthed, in combat, on a taxi, or in disabled PvP instances.",
    }},
    { version = "v1.0.8", lines = {
        "Added optional Blizzard decorative artwork for EllesmereUI Bar 1.",
        "Added automatic Blizzard bar-art scaling and alignment for custom button sizes.",
        "Added Flyout Fix to match spell flyout button size and border style to its parent action bar.",
        "Added persistent toggles for Blizzard Bar Art and Flyout Fix.",
        "Renamed XP Bar to UI Tweaks and consolidated related visual options there.",
    }},
    { version = "v1.0.7", lines = {
        "Rebuilt Blizzard TargetFrame aura skinning for the WoW 12.1 AuraKit system.",
        "Added independent Target Aura Size control.",
        "Added Target Buff filters: All Buffs, Stealable, Big Defensive, and Dispellable.",
        "Added Target Debuff filters: All Debuffs, Own Only, and Important.",
        "Added Target Buff Filter: All Buffs, Own Only, and Important.",
        "Added a separate Target Aura Size control.",
        "Automatically hides Blizzard target and focus status textures.",
    }},
    { version = "v1.0.6", lines = {
        "Added Device Layout automatic Blizzard Edit Mode layout switching.",
        "Added a per-device default Edit Mode layout.",
        "Added optional per-specialization layout overrides.",
        "Added automatic layout switching when changing specialization.",
        "Retained the Right-Click Self Cast compatibility fix for current EllesmereUI action bars.",
    }},
    { version = "v1.0.5", lines = {
        "Fixed Right-Click Self Cast for current EllesmereUI EABButton action bars.",
        "Added Aura Skins module.",
        "Added skinning for Blizzard player buffs and debuffs.",
        "Added skinning for Blizzard target buffs and debuffs.",
        "Added Target Frame Auras toggle.",
        "Added compatibility lockout when EllesmereUI Unit Frames is enabled.",
        "Fixed target aura skinning for pooled target aura buttons.",
        "Added reload confirmation when Aura Skins is enabled or disabled.",
        "Removed the Fafnyir Tools header from Bags & Inventory item tooltips.",
    }},
    { version = "v1.0.4", lines = {
        "Added class colors to character names in item-location tooltips.",
        "Updated About page credit to Envisioned by Fafnyir.",
    }},
    { version = "v1.0.3", lines = {
        "Added About page.",
        "Added version information.",
        "Added changelog.",
        "Added credits.",
        "Added Patreon support button.",
        "Added Bags & Inventory tracking foundation.",
        "Added bag and bank item caching.",
        "Added account gold summary.",
        "Added currency caching.",
        "Added item-location tooltip counts.",
    }},
    { version = "v1.0.2", lines = {
        "Fixed XP Bar gradient flickering.",
        "Fixed Rested XP gradient restoring to white.",
        "Updated project description.",
    }},
    { version = "v1.0.1", lines = {
        "Added XP Bar Gradient.",
        "Added Rested XP Gradient.",
        "Added gradient direction.",
        "Added color pickers.",
    }},
    { version = "v1.0.0", lines = {
        "Initial release.",
        "Added Resting Indicator.",
        "Added Right-Click Self Cast.",
        "Added native EllesmereUI integration.",
    }},
}

local function AddOnLoaded(name)
    if C_AddOns and C_AddOns.IsAddOnLoaded then
        return C_AddOns.IsAddOnLoaded(name) == true
    end
    return IsAddOnLoaded and IsAddOnLoaded(name) == true or false
end

local function AddOnVersion(name)
    local value
    if C_AddOns and C_AddOns.GetAddOnMetadata then
        value = C_AddOns.GetAddOnMetadata(name, "Version")
    elseif GetAddOnMetadata then
        value = GetAddOnMetadata(name, "Version")
    end
    if value == nil or value == "" then
        return "unknown"
    end
    return tostring(value)
end

local function OnOff(value)
    return value and "on" or "off"
end

function feature:GetDiagnostics()
    local clientVersion, clientBuild, _, interfaceVersion
    if GetBuildInfo then
        clientVersion, clientBuild, _, interfaceVersion = GetBuildInfo()
    end

    local db = ns:GetDatabase()
    local enabled = {}
    local function AddFeature(key, text)
        if ns.modules[key] then enabled[#enabled + 1] = text end
    end
    AddFeature("AuraSkins", "Aura Skins=" .. OnOff(db.auraSkins and db.auraSkins.enabled))
    AddFeature("DeviceLayout", "Device Layout=" .. OnOff(db.deviceLayout and db.deviceLayout.enabled))
    AddFeature("FocusHeader", "Focus Header=" .. OnOff(db.focusHeader and db.focusHeader.enabled))
    AddFeature("IconHistoryBorder", "Icon History Border=" .. OnOff(db.iconHistoryBorder and db.iconHistoryBorder.enabled))
    AddFeature("BigWigsBorder", "BigWigs Border=" .. OnOff(db.bigWigsBorder and db.bigWigsBorder.enabled))
    AddFeature("NaowhForeverIconBorders", "Naowh Forever Icon Borders=" .. OnOff(db.naowhForeverIconBorders and db.naowhForeverIconBorders.enabled))
    if ns.modules.NaowhForeverIconBorders then
        enabled[#enabled + 1] = "Clickable Fishing Pole Reminder="
            .. OnOff(db.naowhForeverIconBorders and db.naowhForeverIconBorders.clickableFishingPole)
    end
    AddFeature("CursorReticle", "Click Reticle=" .. OnOff(db.cursorReticle and db.cursorReticle.enabled))
    if ns.modules.SharedArtwork then
        enabled[#enabled + 1] = "Nameplate Arrow=" .. tostring(db.sharedArtwork and db.sharedArtwork.arrow or "native")
        enabled[#enabled + 1] = "Party/Raid Role Artwork=" .. OnOff(db.sharedArtwork and db.sharedArtwork.roles)
    end
    AddFeature("Resting", "Resting=" .. OnOff(db.resting and db.resting.enabled))
    AddFeature("NativeResting", "Native Resting=" .. OnOff(db.nativeResting and db.nativeResting.enabled))
    AddFeature("FPSDisplay", "FPS Display=" .. OnOff(db.fpsDisplay and db.fpsDisplay.enabled))
    AddFeature("NicerDamage", "Nicer Damage=" .. OnOff(db.nicerDamage and db.nicerDamage.enabled))
    AddFeature("TooltipHealthBar", "Tooltip Health Bar Hidden=" .. OnOff(db.tooltipHealthBar and db.tooltipHealthBar.hidden))
    AddFeature("ActionBarMouseover", "Action Bar Mouseover=" .. OnOff(db.actionBarMouseover and db.actionBarMouseover.enabled))
    AddFeature("MinimapButtonCollector", "Fafnyirs Button Collector=" .. OnOff(db.minimapButtonCollector and db.minimapButtonCollector.enabled))
    AddFeature("XPBar", "XP Gradient=" .. OnOff(db.xpBar and db.xpBar.enabled)
        .. "; Rested XP=" .. OnOff(db.xpBar and db.xpBar.restedEnabled)
        .. "; Quest XP=" .. OnOff(db.xpBar and db.xpBar.questEnabled))
    AddFeature("MinimapButton", "Minimap Button=on")
    AddFeature("RightClickSelfCast", "Right-Click Self Cast=" .. OnOff(db.rightClickSelfCast and db.rightClickSelfCast.enabled))
    if ns.IS_FOREVER and ns.modules.Inventory then
        enabled[#enabled + 1] = "Inventory=" .. OnOff(db.inventory and db.inventory.enabled)
        enabled[#enabled + 1] = "Inventory Tooltips=" .. OnOff(db.inventory and db.inventory.tooltips)
    elseif ns.modules.PermanentCompanionPet then
        enabled[#enabled + 1] = "Permanent Companion Pet=" .. OnOff(db.permanentCompanionPet and db.permanentCompanionPet.enabled)
    end

    local euiOptionsReady = ns.HAS_ELLESMEREUI and EllesmereUI
        and type(EllesmereUI.RegisterModule) == "function"

    return table.concat({
        "Fafnyir Tools Diagnostics",
        "Addon: " .. VERSION,
        "Mode: " .. (ns.HAS_ELLESMEREUI and "EllesmereUI integration" or "Standalone"),
        "Flavor: " .. (ns.IS_FOREVER and "Forever" or "Retail"),
        "Client: " .. tostring(clientVersion or "unknown"),
        "Build: " .. tostring(clientBuild or "unknown"),
        "Interface: " .. tostring(interfaceVersion or "unknown"),
        "EllesmereUI: " .. AddOnVersion("EllesmereUI") .. " (" .. (AddOnLoaded("EllesmereUI") and "loaded" or "not loaded") .. ")",
        "FafnyirMedia: " .. AddOnVersion("FafnyirMedia") .. " (" .. (AddOnLoaded("FafnyirMedia") and "loaded" or "not loaded") .. ")",
        "EllesmereUI options API: " .. (euiOptionsReady and "ready" or "missing"),
        "FafnyirTools options: " .. (ns.state.optionsRegistered and "registered" or "not registered"),
        "SavedVariables: " .. (ns:ForeverSavedVariablesUnsafe() and "unsafe (Forever client bug)" or "reliable"),
        "Features: " .. table.concat(enabled, "; "),
    }, "\n")
end

function feature:ShowDiagnostics()
    local report = self:GetDiagnostics()
    if EllesmereUI and EllesmereUI.ShowCopyPopup then
        EllesmereUI:ShowCopyPopup(
            "Fafnyir Tools Diagnostics",
            "Copy this report when requesting support. It contains no character or account data.",
            report
        )
        return
    end

    for line in string.gmatch(report, "[^\n]+") do
        ns:Print(line)
    end
end

local function AddText(parent, text, y, size, alpha)
    local fs = EllesmereUI.MakeFont(parent, size or 12, nil, 1, 1, 1, alpha or 1)
    fs:SetPoint("TOPLEFT", parent, "TOPLEFT", 8, y)
    fs:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -8, y)
    fs:SetJustifyH("LEFT")
    fs:SetWordWrap(true)
    fs:SetText(text)
    fs:SetHeight(0)
    local height = math.max(22, fs:GetStringHeight() + 4)
    fs:SetHeight(height)
    return height
end

function feature:BuildOptions(parent, yOffset)
    local W = EllesmereUI.Widgets
    local y = yOffset
    local h

    parent._showRowDivider = true

    _, h = W:SectionHeader(parent, ns.HAS_ELLESMEREUI
        and T("ABOUT.FAFNYIR_TOOLS_FOR_ELLESMEREUI") or T("ABOUT.FAFNYIR_TOOLS"), y)
    y = y - h
    h = AddText(parent, ns.HAS_ELLESMEREUI
        and T("CORE.A_COLLECTION_OF_ENHANCEMENTS_FOR_ELLESMEREUI")
        or T("CORE.STANDALONE_DESCRIPTION"), y - 4, 13, 0.85)
    y = y - h - 10

    _, h = W:SectionHeader(parent, T("ABOUT.VERSION"), y)
    y = y - h
    _, h = W:DualRow(parent, y,
        { type="label", text=VERSION },
        { type="label", text="" })
    y = y - h

    _, h = W:SectionHeader(parent, T("ABOUT.SUPPORT_DIAGNOSTICS"), y)
    y = y - h
    _, h = W:DualRow(parent, y,
        {
            type="button",
            text=T("ABOUT.COPY_DIAGNOSTICS"),
            onClick=function() feature:ShowDiagnostics() end,
        },
        { type="label", text=T("ABOUT.NO_CHARACTER_NAMES_ACCOUNT_DETAILS_OR_SAVEDVARIABLES_AR") })
    y = y - h

    if not ns.HAS_ELLESMEREUI and ns.StandaloneUI then
        _, h = W:SectionHeader(parent, T("ABOUT.STANDALONE_WINDOW"), y)
        y = y - h
        _, h = W:DualRow(parent, y,
            {
                type="toggle",
                text=T("ABOUT.ENABLE_FAFNYIR_SKIN"),
                getValue=function()
                    local settings = ns:GetDatabase().standaloneWindow
                    return not settings or settings.skinEnabled ~= false
                end,
                setValue=function(value)
                    local db = ns:GetDatabase()
                    db.standaloneWindow = db.standaloneWindow or {}
                    db.standaloneWindow.skinEnabled = value == true
                    ns.StandaloneUI:ShowConfirmPopup({
                        title=T("ABOUT.STANDALONE_SKIN_CHANGED"),
                        message=T("ABOUT.STANDALONE_SKIN_RELOAD"),
                        confirmText=T("CORE.RELOAD_NOW"),
                        cancelText=T("CORE.LATER"),
                        reload=true,
                    })
                end,
            },
            { type="label", text=T("ABOUT.STANDALONE_SKIN_NOTE") })
        y = y - h
        _, h = W:DualRow(parent, y,
            {
                type="button",
                text=T("ABOUT.RESET_WINDOW_SIZE"),
                onClick=function() ns.StandaloneUI:ResetWindowSize() end,
            },
            { type="label", text=T("ABOUT.WINDOW_SIZE_IS_SAVED_FOR_THIS_INSTALLATION") })
        y = y - h
    end

    _, h = W:SectionHeader(parent, T("ABOUT.CHANGELOG"), y)
    y = y - h
    for _, entry in ipairs(CHANGELOG) do
        h = AddText(parent, entry.version, y - 2, 12, 1)
        y = y - h
        for _, line in ipairs(entry.lines) do
            h = AddText(parent, "• " .. line, y - 1, 11, 0.78)
            y = y - h
        end
        y = y - 8
    end

    _, h = W:SectionHeader(parent, T("ABOUT.CREDITS"), y)
    y = y - h
    h = AddText(parent, "Envisioned by Fafnyir", y - 2, 12, 1)
    y = y - h
    h = AddText(parent, "Special thanks to Ellesmere, creator of EllesmereUI.", y - 1, 11, 0.78)
    y = y - h - 8

    h = AddText(parent, "Permanent Companion Pet idea by Eiya — twitch.tv/eiya", y - 1, 11, 0.78)
    y = y - h

    h = AddText(parent, "Original Companion Pet WeakAura: raine (wago.io/3It1XU72A).", y - 1, 11, 0.78)
    y = y - h

    h = AddText(parent, "Chinese localization by Yilang.", y - 1, 11, 0.78)
    y = y - h

    _, h = W:SectionHeader(parent, T("ABOUT.SUPPORT_DEVELOPMENT"), y)
    y = y - h
    _, h = W:DualRow(parent, y,
        {
            type="button",
            text=T("ABOUT.SUPPORT_ON_PATREON"),
            buttonText=T("ABOUT.OPEN_PATREON"),
            onClick=function()
                if C_Browser and C_Browser.OpenExternalLink then
                    C_Browser.OpenExternalLink(PATREON_URL)
                elseif LaunchURL then
                    LaunchURL(PATREON_URL)
                else
                    ns:Print(PATREON_URL)
                end
            end,
        },
        { type="label", text=PATREON_URL })
    y = y - h

    return math.abs(y)
end
