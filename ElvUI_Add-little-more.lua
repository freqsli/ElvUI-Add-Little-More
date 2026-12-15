local ADDON_NAME = ...
local LOCALES = {
    en = {
        addonName = "Add Little More",
        instanceIndicator = "Instance Indicator",
        tabDifficulty = "Instance",
        tabDelete = "Delete",
        tabMapPin = "Map Pin",
        tabLanguage = "Language",
        tabSkins = "Skins",
        skinVehicleExitButton = "Skin the vehicle / flight exit button",
        diffTorghast = "Torghast",
        diffBattleground = "Battleground",
        diffArena = "Arena",
        diffScenario = "Scenario",

        diffNormal = "Normal",
        diffHeroic = "Heroic",
        diffMythic = "Mythic",
        diffMythicPlus = "Mythic+",
        diffTimewalking = "Timewalking",
        diffLFR = "LFR",

        languageLabel = "Addon language",
        hideBlizzardDiff = "Hide and replace the default Blizzard difficulty indicator on the minimap",
        trackInstanceEntries = "Track instance entry limit",
        trackInstanceEntriesDesc = "Locally track dungeon and raid entries and show the count and unlock time",
        fontSize = "Tag font size",
        resetDifficulty = "Reset to default",
        tagsHeader = "Difficulty tags and colors",

        quickDelete = "Replace typing the confirmation word with a one-click button when deleting items",

        showPinDistance = "Show the distance to the Map Pin target under the pin icon",
        showPinUnit = "Show the unit suffix (m / in) next to the distance",
        pinUnitLabel = "Distance unit",
        pinUnitMeters = "Meters (m)",
        pinUnitInches = "Inches (in)",
        pinFontName = "Map Pin distance font",
        pinFontSize = "Map Pin distance font size",
        pinColor = "Map Pin distance color",
        resetMapPin = "Reset to default",
        pinUnitMetersShort = "m",
        pinUnitInchesShort = "in",

        previewInstance = "Position preview",
        previewDiff = "Preview",
        tooltipInstance = "Instance:",
        tooltipDifficulty = "Difficulty:",
        tooltipGroupSize = "Players in group:",
        tooltipSolo = "Solo",
        tooltipInstanceLimit = "Instances in the last hour:",
        tooltipInstanceUnlock = "Next slot:",
        tooltipInstanceReady = "Available",
        chatInstanceLimitTimer = "Instance limit |cffff0000reached|r: %d/%d entries in the last hour. Next slot in %s. (This is a local count. If it does not match the server lockout, the server-side count may already have reached the limit.)",
        chatInstanceLimitReady = "Instance limit |cffff0000reached|r: %d/%d entries in the last hour. Next slot: %s. (This is a local count. If it does not match the server lockout, the server-side count may already have reached the limit.)",
        pinTooltipTitle = "Map Pin Distance",
        deleteTooltipTitle = "Quick delete confirmation",
        deleteTooltipDesc = "Click to fill in %s and unlock the confirm button",
        resetDone = "Default settings restored.",
        reloadRequired = "Type /reload to restore the default Blizzard difficulty indicator.",
    },
    pl = {
        addonName = "Add Little More",
        instanceIndicator = "Wskaźnik instancji",
        tabDifficulty = "Instancje",
        tabDelete = "Usuwanie",
        tabMapPin = "Map Pin",
        tabLanguage = "Język",
        tabSkins = "Stylowanie",
        skinVehicleExitButton = "Stylowanie przycisku wyjścia z pojazdu / lotu",
        diffTorghast = "Torghast",
        diffBattleground = "Pole bitwy",
        diffArena = "Arena",
        diffScenario = "Scenariusz",

        diffNormal = "Normalny",
        diffHeroic = "Heroiczny",
        diffMythic = "Mityczny",
        diffMythicPlus = "Mityczny+",
        diffTimewalking = "Wędrówka w czasie",
        diffLFR = "LFR",

        languageLabel = "Język addonu",
        hideBlizzardDiff = "Ukryj i zastąp domyślny wskaźnik trudności Blizzarda na minimapie",
        trackInstanceEntries = "Śledź limit wejść do instancji",
        trackInstanceEntriesDesc = "Lokalnie zliczaj wejścia do dungeonów i raidów oraz pokazuj licznik i czas odblokowania",
        fontSize = "Rozmiar czcionki tagu",
        resetDifficulty = "Przywróć domyślne",
        tagsHeader = "Tagi i kolory poziomów trudności",

        quickDelete = "Zamiast wpisywać słowo potwierdzenia przy usuwaniu przedmiotów, użyj przycisku",

        showPinDistance = "Pokaż odległość do celu Map Pin pod ikoną pina",
        showPinUnit = "Pokazuj jednostkę (m / in) przy odległości",
        pinUnitLabel = "Jednostka odległości",
        pinUnitMeters = "Metry (m)",
        pinUnitInches = "Cale (in)",
        pinFontName = "Czcionka odległości Map Pin",
        pinFontSize = "Rozmiar czcionki odległości Map Pin",
        pinColor = "Kolor odległości Map Pin",
        resetMapPin = "Przywróć domyślne",
        pinUnitMetersShort = "m",
        pinUnitInchesShort = "in",

        previewInstance = "Podgląd pozycji",
        previewDiff = "Podgląd",
        tooltipInstance = "Instancja:",
        tooltipDifficulty = "Trudność:",
        tooltipGroupSize = "Gracze w grupie:",
        tooltipSolo = "Solo",
        tooltipInstanceLimit = "Instancje w ostatniej godzinie:",
        tooltipInstanceUnlock = "Następne wejście:",
        tooltipInstanceReady = "Dostępne",
        chatInstanceLimitTimer = "Limit wejść do instancji |cffff0000osiągnięty|r: %d/%d wejść w ostatniej godzinie. Następne wejście za %s. (To licznik lokalny. Jeśli nie zgadza się z blokadą serwera, licznik po stronie serwera mógł już osiągnąć limit.)",
        chatInstanceLimitReady = "Limit wejść do instancji |cffff0000osiągnięty|r: %d/%d wejść w ostatniej godzinie. Następne wejście: %s. (To licznik lokalny. Jeśli nie zgadza się z blokadą serwera, licznik po stronie serwera mógł już osiągnąć limit.)",
        pinTooltipTitle = "Odległość Map Pin",
        deleteTooltipTitle = "Szybkie potwierdzenie usunięcia",
        deleteTooltipDesc = "Kliknij, aby wpisać %s i odblokować przycisk potwierdzenia",
        resetDone = "Przywrócono ustawienia domyślne.",
        reloadRequired = "Wpisz /reload, aby przywrócić domyślny wskaźnik trudności Blizzarda.",
    },
}

local DEFAULT_DIFFS = {
    [1]  = { labelKey = "diffNormal",      tag = "N",   color = "0fff00" },
    [2]  = { labelKey = "diffHeroic",      tag = "H",   color = "206fff" },
    [23] = { labelKey = "diffMythic",      tag = "M",   color = "af39ff" },
    [8]  = { labelKey = "diffMythicPlus",  tag = "M+",  color = "af39ff" },
    [24] = { labelKey = "diffTimewalking", tag = "TW",  color = "00c7ff" },
    [17] = { labelKey = "diffLFR",         tag = "LFR", color = "ff8a17" },
    [14] = { labelKey = "diffNormal",      tag = "N",   color = "0fff00" },
    [15] = { labelKey = "diffHeroic",      tag = "H",   color = "206fff" },
    [16] = { labelKey = "diffMythic",      tag = "M",   color = "af39ff" },
    TORGHAST = { labelKey = "diffTorghast", tag = "TG", color = "f6f6ff" },
    PVP_BATTLEGROUND = { labelKey = "diffBattleground", tag = "BG", color = "e6e444" },
    PVP_ARENA = { labelKey = "diffArena", tag = "ARENA", color = "ff393e" },
    SCENARIO = { labelKey = "diffScenario", tag = "SC", color = "49ffc2" },
}

local ID_ALIASES = {
    [3]  = 1,
    [4]  = 1,
    [9]  = 1,
    [5]  = 2,
    [6]  = 2,
    [7]  = 17,
    [33] = 24,
    [45] = 8,
    [208]= 24,
    [205]= 24,
}

local FIXED_RAID_SIZES = {
    [3] = 10,
    [4] = 25,
    [5] = 10,
    [6] = 25,
    [9] = 40,
}

local DIFF_ORDER = { 1, 2, 23, 8, 24, 17, "TORGHAST", "PVP_BATTLEGROUND", "PVP_ARENA", "SCENARIO" }

local PVP_SCENARIO_IDS = { [25] = true, [32] = true, [45] = true }

local DEFAULTS = {
    language = "en",
    point = "TOP",
    relPoint = "TOP",
    x = 0,
    y = -6,
    fontSize = 12,
    outline = "OUTLINE",
    hideBlizzardDiff = true,
    quickDelete = true,
    customDiffs = {},
    showPinDistance = true,
    showPinUnit = true,
    pinUnit = "meters",
    pinFontKey = "__WOW_DEFAULT__",
    pinFontSize = 12,
    pinColor = "ffd100",
    pinOffsetY = 6,
    instanceEntries = {},
    trackInstanceEntries = true,
    skinVehicleExitButton = true,
}

ELVUI_ALM = type(ELVUI_ALM) == "table" and ELVUI_ALM or {}

local dbChecked = false

local function EnsureDB()
    if dbChecked and type(ELVUI_ALM) == "table" then return end
    if type(ELVUI_ALM) ~= "table" then
        ELVUI_ALM = {}
    end
    ELVUI_ALM.showInOpenWorld = nil
    ELVUI_ALM.pinMoveMode = nil
    ELVUI_ALM.pinPoint = nil
    ELVUI_ALM.pinRelPoint = nil
    ELVUI_ALM.pinX = nil
    ELVUI_ALM.pinY = nil
    for k, v in pairs(DEFAULTS) do
        if ELVUI_ALM[k] == nil then
            if type(v) == "table" then
                ELVUI_ALM[k] = {}
            else
                ELVUI_ALM[k] = v
            end
        elseif type(v) == "table" and type(ELVUI_ALM[k]) ~= "table" then
            ELVUI_ALM[k] = {}
        end
    end
    if ELVUI_ALM.language ~= "en" and ELVUI_ALM.language ~= "pl" then
        ELVUI_ALM.language = "en"
    end
    if ELVUI_ALM.pinUnit ~= "meters" and ELVUI_ALM.pinUnit ~= "inches" then
        ELVUI_ALM.pinUnit = "meters"
    end
    dbChecked = true
end

local function L(key)
    EnsureDB()
    local langTable = LOCALES[ELVUI_ALM.language] or LOCALES.en
    return langTable[key] or LOCALES.en[key] or key
end

local function GetDiffLabel(diffID)
    local def = DEFAULT_DIFFS[diffID]
    if not def then return tostring(diffID) end
    return L(def.labelKey)
end

local WOW_DEFAULT_FONT = STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"

local BUILTIN_FONTS = {
    { key = "__WOW_DEFAULT__", label = "WoW Default (FRIZQT)",      path = STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF" },
    { key = "DORIS_PP",        label = "Doris PP",                  path = "Interface\\AddOns\\SharedMedia\\fonts\\DorisPP.ttf" },
    { key = "DORIS_PP_BOLD",   label = "Doris PP Bold",             path = "Interface\\AddOns\\SharedMedia\\fonts\\DorisPPBold.ttf" },
    { key = "FRIZQT",          label = "Friz Quadrata (FRIZQT)",    path = "Fonts\\FRIZQT__.TTF" },
    { key = "ARIALN",          label = "Arial Narrow (ARIALN)",     path = "Fonts\\ARIALN.TTF" },
    { key = "MORPHEUS",        label = "Morpheus (MORPHEUS)",       path = "Fonts\\MORPHEUS.ttf" },
    { key = "SKURRI",          label = "Skurri (SKURRI)",           path = "Fonts\\SKURRI.ttf" },
}

local function GetAvailablePinFonts()
    local list = {}
    local seen = {}
    local seenPaths = {}

    local LSM = _G.LibStub and _G.LibStub("LibSharedMedia-3.0", true)
    if LSM and LSM.HashTable then
        local hash = LSM:HashTable("font")
        if type(hash) == "table" then
            local names = {}
            for fontName in pairs(hash) do
                if type(fontName) == "string" and fontName ~= "" then
                    table.insert(names, fontName)
                end
            end
            table.sort(names)
            for _, fontName in ipairs(names) do
                local path = hash[fontName]
                local key = "LSM:" .. fontName
                if type(path) == "string" and path ~= "" and not seen[key] then
                    table.insert(list, { key = key, label = fontName, path = path })
                    seen[key] = true
                    seenPaths[path:lower()] = true
                end
            end
        end
    end

    for _, item in ipairs(BUILTIN_FONTS) do
        local normPath = type(item.path) == "string" and item.path:lower() or ""
        if not seen[item.key] and (normPath == "" or not seenPaths[normPath]) then
            table.insert(list, { key = item.key, label = item.label, path = item.path })
            seen[item.key] = true
            if normPath ~= "" then
                seenPaths[normPath] = true
            end
        end
    end

    return list
end

local function GetPinFontValues()
    local values = {}
    for _, item in ipairs(GetAvailablePinFonts()) do
        values[item.key] = item.label
    end
    return values
end

local function ResolvePinFontPathUncached(fontKey)
    local fallback = STANDARD_TEXT_FONT or WOW_DEFAULT_FONT or "Fonts\\FRIZQT__.TTF"
    if not fontKey or fontKey == "" or fontKey == "__WOW_DEFAULT__" then
        return fallback, true
    end

    if type(fontKey) == "string" and fontKey:sub(1, 4) == "LSM:" then
        local lsmName = fontKey:sub(5)
        local LSM = _G.LibStub and _G.LibStub("LibSharedMedia-3.0", true)
        if LSM and LSM.Fetch then
            local fetched = LSM:Fetch("font", lsmName, true)
            if type(fetched) == "string" and fetched ~= "" then
                return fetched, true
            end
        end
    end

    for _, item in ipairs(GetAvailablePinFonts()) do
        if item.key == fontKey and type(item.path) == "string" and item.path ~= "" then
            return item.path, true
        end
    end

    if fontKey == "DORIS_PP" then
        return "Interface\\AddOns\\SharedMedia\\fonts\\DorisPP.ttf", true
    end

    return fallback, false
end

local pinFontPathCache = {}

local function ResolvePinFontPath(fontKey)
    local cacheKey = fontKey or ""
    local cached = pinFontPathCache[cacheKey]
    if cached then return cached end

    local path, resolved = ResolvePinFontPathUncached(fontKey)
    if resolved then
        pinFontPathCache[cacheKey] = path
    end
    return path
end

local function ApplyFontPath(fontString, fontPath, size, flags)
    if not fontString or not fontString.SetFont then return end
    local finalSize = tonumber(size) or 12
    if finalSize < 6 or finalSize > 64 then
        finalSize = 12
    end
    local finalFlags = flags or "OUTLINE"
    local pathToUse = (type(fontPath) == "string" and fontPath ~= "") and fontPath or WOW_DEFAULT_FONT

    if fontString._almFontPath == pathToUse
        and fontString._almFontSize == finalSize
        and fontString._almFontFlags == finalFlags then
        local _, currentSize = fontString:GetFont()
        if currentSize == finalSize then return end
    end

    local ok = pcall(fontString.SetFont, fontString, pathToUse, finalSize, finalFlags)
    if ok then
        fontString._almFontPath = pathToUse
        fontString._almFontSize = finalSize
        fontString._almFontFlags = finalFlags
        return
    end
    ok = pcall(fontString.SetFont, fontString, WOW_DEFAULT_FONT, finalSize, "OUTLINE")
    if not ok then
        pcall(fontString.SetFont, fontString, "Fonts\\FRIZQT__.TTF", finalSize, "OUTLINE")
    end
end

local function ApplyWoWFont(fontString, size, flags)
    ApplyFontPath(fontString, WOW_DEFAULT_FONT, size, flags)
end

local function ApplyPinFont(fontString, size, flags)
    local chosenPath = ResolvePinFontPath(ELVUI_ALM and ELVUI_ALM.pinFontKey)
    ApplyFontPath(fontString, chosenPath, size, flags)
end

local function SafeSetText(fontString, value, size, flags)
    if not fontString or not fontString.SetText then return end
    ApplyWoWFont(fontString, size, flags)
    local str = tostring(value or "")
    if str == "" then
        fontString:SetText("")
        return
    end
    local ok = pcall(fontString.SetText, fontString, str)
    if not ok then
        ApplyWoWFont(fontString, 12, "OUTLINE")
        pcall(fontString.SetText, fontString, str)
    end
end

local function SafeSetPinText(fontString, value, size, flags)
    if not fontString or not fontString.SetText then return end
    ApplyPinFont(fontString, size, flags)
    local str = tostring(value or "")
    if str == "" then
        fontString:SetText("")
        return
    end
    local ok = pcall(fontString.SetText, fontString, str)
    if not ok then
        ApplyWoWFont(fontString, 12, "OUTLINE")
        pcall(fontString.SetText, fontString, str)
    end
end

local function IsLorewalkingActive(difficultyName)
    if C_QuestLog and C_QuestLog.IsLorewalking and C_QuestLog.IsLorewalking() then
        return true
    end
    if C_Lorewalking and C_Lorewalking.IsActive and C_Lorewalking.IsActive() then
        return true
    end
    if type(difficultyName) == "string" then
        local lower = difficultyName:lower()
        if lower:find("lorewalking", 1, true) or lower:find("storywalking", 1, true) or lower:find("story mode", 1, true) then
            return true
        end
    end
    return false
end

local function GetActualPartyOrRaidCount()
    if IsInRaid() and GetNumGroupMembers then
        return GetNumGroupMembers() or 1
    end
    if IsInGroup() and GetNumSubgroupMembers then
        return (GetNumSubgroupMembers() or 0) + 1
    end
    return 1
end

local function GetDiffConfig(id)
    EnsureDB()
    local canonicalID = ID_ALIASES[id] or id
    local def = DEFAULT_DIFFS[canonicalID]
    if not def then return nil end
    local custom = ELVUI_ALM.customDiffs and ELVUI_ALM.customDiffs[canonicalID]
    return {
        label = GetDiffLabel(canonicalID),
        tag = (custom and custom.tag ~= nil and custom.tag ~= "") and custom.tag or def.tag,
        color = (custom and custom.color ~= nil and custom.color ~= "") and custom.color or def.color,
    }
end

local function SuppressDefaultDifficulty()
    if not ELVUI_ALM.hideBlizzardDiff then return end

    if _G.MinimapCluster and _G.MinimapCluster.InstanceDifficulty then
        local idf = _G.MinimapCluster.InstanceDifficulty
        idf:SetAlpha(0)
        idf:Hide()
        if not idf._mdtHooked then
            hooksecurefunc(idf, "Show", function(self)
                if ELVUI_ALM.hideBlizzardDiff then
                    self:SetAlpha(0)
                    self:Hide()
                end
            end)
            idf._mdtHooked = true
        end
    end

    local legacyFrames = {
        _G.MiniMapInstanceDifficulty,
        _G.GuildInstanceDifficulty,
        _G.MiniMapChallengeMode,
    }
    for _, f in ipairs(legacyFrames) do
        if f then
            f:SetAlpha(0)
            f:Hide()
            if not f._mdtHooked then
                hooksecurefunc(f, "Show", function(self)
                    if ELVUI_ALM.hideBlizzardDiff then
                        self:SetAlpha(0)
                        self:Hide()
                    end
                end)
                f._mdtHooked = true
            end
        end
    end

    if _G.ElvUI then
        local E = unpack(_G.ElvUI)
        local MM = E and E:GetModule("Minimap", true)
        if MM and MM.UpdateSettings and not MM._mdtHooked then
            hooksecurefunc(MM, "UpdateSettings", function()
                if ELVUI_ALM.hideBlizzardDiff and _G.MinimapCluster and _G.MinimapCluster.InstanceDifficulty then
                    _G.MinimapCluster.InstanceDifficulty:Hide()
                end
            end)
            MM._mdtHooked = true
        end
    end
end

local function GetTargetMinimap()
    if _G.ElvUI and _G.MMHolder and _G.MMHolder:IsShown() then
        return _G.MMHolder, true
    end
    if _G.Minimap and _G.Minimap.backdrop then
        return _G.Minimap.backdrop, true
    end
    return _G.Minimap, false
end

local badge = CreateFrame("Frame", "MDT_BadgeFrame", UIParent)
badge:SetSize(110, 22)
badge:SetFrameStrata("MEDIUM")
badge:EnableMouse(true)

local text = badge:CreateFontString(nil, "OVERLAY")
text:SetPoint("CENTER", badge, "CENTER", 0, 0)
text:SetJustifyH("CENTER")
ApplyWoWFont(text, 12, "OUTLINE")

local function ApplyStyle()
    local targetMap, isElvUI = GetTargetMinimap()
    if not targetMap then return end

    badge:SetParent(targetMap)
    badge:SetFrameStrata("HIGH")
    badge:SetFrameLevel((targetMap:GetFrameLevel() or 5) + 15)

    if not badge._almMoverCreated then
        badge:ClearAllPoints()
        local yOffset = ELVUI_ALM.y or -6
        if isElvUI and ELVUI_ALM.point == "TOP" and ELVUI_ALM.y == -6 then
            yOffset = -8
        end
        badge:SetPoint(ELVUI_ALM.point or "TOP", targetMap, ELVUI_ALM.relPoint or "TOP", ELVUI_ALM.x or 0, yOffset)
    end

    ApplyWoWFont(text, ELVUI_ALM.fontSize or 12, ELVUI_ALM.outline or "OUTLINE")
end

local function GetCurrentDifficultyInfo()
    local inInstance, instanceType = IsInInstance()
    local name, _, difficultyID, difficultyName, maxPlayers, _, _, _, instanceGroupSize = GetInstanceInfo()

    local lorewalking = IsLorewalkingActive(difficultyName)
    local lowerName = type(name) == "string" and name:lower() or ""
    if lowerName:find("garrison", 1, true) then
        return nil
    end
    if not inInstance and not lorewalking then
        return nil
    end

    local lookupID = lorewalking and 24 or difficultyID
    local canonicalID = ID_ALIASES[lookupID] or lookupID
    if lowerName:find("torghast", 1, true) then
        canonicalID = "TORGHAST"
    elseif instanceType == "arena" then
        canonicalID = "PVP_ARENA"
    elseif instanceType == "pvp" or PVP_SCENARIO_IDS[difficultyID] then
        canonicalID = "PVP_BATTLEGROUND"
    elseif instanceType == "scenario" then
        canonicalID = "SCENARIO"
    end
    local cfg = GetDiffConfig(canonicalID)

    local sizeSuffix = ""
    if canonicalID ~= "TORGHAST" and canonicalID ~= "PVP_ARENA" and canonicalID ~= "PVP_BATTLEGROUND" and canonicalID ~= "SCENARIO" and not lorewalking and instanceType == "raid" and FIXED_RAID_SIZES[difficultyID] then
        sizeSuffix = tostring(FIXED_RAID_SIZES[difficultyID])
    end

    local colorHex = (cfg and cfg.color) or "ffd100"
    local actualCount = GetActualPartyOrRaidCount()
    if lorewalking and (not IsInGroup() and not IsInRaid()) then
        actualCount = 1
    elseif instanceGroupSize and instanceGroupSize > 0 and not lorewalking then
        actualCount = instanceGroupSize
    end

    if canonicalID == 8 and C_ChallengeMode and C_ChallengeMode.GetActiveKeystoneInfo then
        local level = C_ChallengeMode.GetActiveKeystoneInfo()
        if level and level > 0 and cfg then
            return ("|cff%s%s%d|r"):format(cfg.color, cfg.tag, level), name, difficultyName, colorHex, actualCount
        end
    end

    if cfg then
        return ("|cff%s%s%s|r"):format(cfg.color, cfg.tag, sizeSuffix), name, difficultyName, colorHex, actualCount
    end

    if difficultyName and difficultyName ~= "" then
        local shortFallback = difficultyName:sub(1, 3):upper()
        return ("|cffffd100%s%s|r"):format(shortFallback, sizeSuffix), name, difficultyName, colorHex, actualCount
    end

    return nil
end

local lastInfo = {}

local layoutApplied = false

local function UpdateTag(forceLayout)
    if forceLayout or not layoutApplied then
        SuppressDefaultDifficulty()
        ApplyStyle()
        layoutApplied = true
    end
    local formattedTag, instName, diffName, diffColor, groupSize = GetCurrentDifficultyInfo()
    lastInfo = {
        instName = instName,
        diffName = diffName,
        diffColor = diffColor,
        groupSize = groupSize,
    }

    if formattedTag then
        SafeSetText(text, formattedTag, ELVUI_ALM.fontSize or 12, ELVUI_ALM.outline or "OUTLINE")
        badge:Show()
    else
        SafeSetText(text, "", ELVUI_ALM.fontSize or 12, ELVUI_ALM.outline or "OUTLINE")
        badge:Hide()
    end
end

local function SkinTooltipElvUI(tt)
    if not tt or not _G.ElvUI then return end
    local E = unpack(_G.ElvUI)
    local TT = E and E:GetModule("Tooltip", true)
    if TT and TT.SetStyle then
        TT:SetStyle(tt)
    elseif tt.SetTemplate then
        tt:SetTemplate("Transparent")
    end
end

local function SkinButtonElvUI(btn)
    if not btn or btn._mdtSkinned or not _G.ElvUI then return end
    local E = unpack(_G.ElvUI)
    local S = E and E:GetModule("Skins", true)
    if S and S.HandleButton then
        S:HandleButton(btn)
        btn._mdtSkinned = true
    end
end

local VEHICLE_EXIT_RETRY_DELAYS = { 0, 0.1, 0.5, 1.5 }
local vehicleExitScheduled = false

local function ApplyVehicleExitButtonSkin()
    EnsureDB()

    if not ELVUI_ALM.skinVehicleExitButton then return end
    if not _G.ElvUI then return end

    local button = _G.MainMenuBarVehicleLeaveButton
    if not button then return end

    if not button:IsShown() then return end

    if type(button.CreateBackdrop) ~= "function"
        or type(button.StyleButton) ~= "function" then
        return
    end

    if not button.backdrop then
        local ok = pcall(button.CreateBackdrop, button, nil, true)
        if not ok then return end
    end
    if button.backdrop and button.backdrop.IsShown and not button.backdrop:IsShown() then
        button.backdrop:Show()
    end

    if not button.hover then
        pcall(button.StyleButton, button, nil, true, true)
    end

    local E = unpack(_G.ElvUI)
    local arrowPath = E and E.Media and E.Media.Textures and E.Media.Textures.ArrowUp

    local function StyleTexture(tex, r, g, b)
        if not tex then return end
        if arrowPath then
            if tex._almArrow and tex:GetTexture() == arrowPath then return end
            tex._almArrow = true
            pcall(function()
                tex:ClearAllPoints()
                tex:SetPoint("TOPLEFT", button, "TOPLEFT", 4, -4)
                tex:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -4, 4)
                tex:SetTexture(arrowPath)
                tex:SetTexCoord(0, 1, 0, 1)
                tex:SetRotation(math.pi)
                tex:SetVertexColor(r, g, b)
            end)
        else
            pcall(tex.SetTexCoord, tex, 0.220625, 0.799375, 0.220625, 0.779375)
        end
    end

    StyleTexture(button:GetNormalTexture(), 1, 1, 1)
    StyleTexture(button:GetPushedTexture(), 1, 0, 0)

    if hooksecurefunc and not button._almHighlightHooked then
        hooksecurefunc(button, "SetHighlightTexture", function(self, texture)
            local hover = self.hover
            if hover and texture ~= hover then
                self:SetHighlightTexture(hover)
            end
        end)

        button._almHighlightHooked = true
    end

    local hover = button.hover
    if hover and button.GetHighlightTexture and button:GetHighlightTexture() ~= hover then
        pcall(button.SetHighlightTexture, button, hover)
    end

    button._almVehicleExitSkinned = true
end

local function ScheduleVehicleExitSkin()
    if vehicleExitScheduled then return end
    vehicleExitScheduled = true

    local last = #VEHICLE_EXIT_RETRY_DELAYS
    for i, delay in ipairs(VEHICLE_EXIT_RETRY_DELAYS) do
        C_Timer.After(delay, function()
            ApplyVehicleExitButtonSkin()
            if i == last then
                vehicleExitScheduled = false
            end
        end)
    end
end

local function ReapplyVehicleExitButtonSkin()
    ApplyVehicleExitButtonSkin()
    ScheduleVehicleExitSkin()
end

local function HookVehicleExitButtonSkin()
    local button = _G.MainMenuBarVehicleLeaveButton

    if button and not button._almVehicleExitHooked then
        button._almVehicleExitHooked = true

        for _, method in ipairs({ "Update", "UpdateShownState", "Show", "SetShown" }) do
            if type(button[method]) == "function" then
                pcall(hooksecurefunc, button, method, ReapplyVehicleExitButtonSkin)
            end
        end

        pcall(button.HookScript, button, "OnShow", ReapplyVehicleExitButtonSkin)
    end

    if _G.ElvUI then
        local E = unpack(_G.ElvUI)
        local AB = E and E:GetModule("ActionBars", true)

        if AB then
            if type(AB.CreateVehicleLeave) == "function"
                and not AB._almVehicleExitCreateHooked then

                AB._almVehicleExitCreateHooked = true
                hooksecurefunc(AB, "CreateVehicleLeave", function()
                    C_Timer.After(0, function()
                        HookVehicleExitButtonSkin()
                        ReapplyVehicleExitButtonSkin()
                    end)
                end)
            end

            if type(AB.UpdateVehicleLeave) == "function"
                and not AB._almVehicleExitUpdateHooked then

                AB._almVehicleExitUpdateHooked = true
                hooksecurefunc(AB, "UpdateVehicleLeave", ReapplyVehicleExitButtonSkin)
            end
        end
    end

    ReapplyVehicleExitButtonSkin()
end

local vehicleExitEventFrame = CreateFrame("Frame")
for _, eventName in ipairs({
    "PLAYER_ENTERING_WORLD",
    "PLAYER_CONTROL_LOST",
    "PLAYER_CONTROL_GAINED",
    "UPDATE_BONUS_ACTIONBAR",
    "UPDATE_POSSESS_BAR",
    "UPDATE_VEHICLE_ACTIONBAR",
    "UNIT_ENTERED_VEHICLE",
    "UNIT_EXITED_VEHICLE",
    "VEHICLE_UPDATE",
    "TAXIMAP_OPENED",
    "TAXIMAP_CLOSED",
}) do
    pcall(vehicleExitEventFrame.RegisterEvent, vehicleExitEventFrame, eventName)
end
vehicleExitEventFrame:SetScript("OnEvent", function()
    HookVehicleExitButtonSkin()
end)

local function OpenElvUIOptions()
    if _G.ElvUI then
        local E = unpack(_G.ElvUI)
        if E and E.ToggleOptions then
            E:ToggleOptions("AddLittleMoreElvUI")
        end
    end
end

local INSTANCE_ENTRY_LIMIT = 10
local INSTANCE_ENTRY_WINDOW = 3600

local function GetInstanceEntryTimestamp()
    if GetServerTime then
        return GetServerTime()
    end
    return time()
end

local function PruneInstanceEntries(now)
    EnsureDB()
    local entries = ELVUI_ALM.instanceEntries
    local kept = {}
    for _, entry in ipairs(entries) do
        local enteredAt = type(entry) == "table" and (entry.enteredAt or entry.time) or nil
        if type(enteredAt) == "number"
            and now - enteredAt < INSTANCE_ENTRY_WINDOW
            and now >= enteredAt then
            kept[#kept + 1] = { enteredAt = enteredAt }
        end
    end
    table.sort(kept, function(a, b)
        return a.enteredAt < b.enteredAt
    end)
    ELVUI_ALM.instanceEntries = kept
    return kept
end

local function TrackInstanceEntry()
    EnsureDB()
    if not ELVUI_ALM.trackInstanceEntries then return end
    local inInstance, instanceType = IsInInstance()
    if not inInstance or (instanceType ~= "party" and instanceType ~= "raid") then
        return
    end

    local now = GetInstanceEntryTimestamp()
    local entries = PruneInstanceEntries(now)
    entries[#entries + 1] = { enteredAt = now }
    table.sort(entries, function(a, b)
        return a.enteredAt < b.enteredAt
    end)
end

local function GetInstanceEntryInfo()
    local now = GetInstanceEntryTimestamp()
    local entries = PruneInstanceEntries(now)
    local remaining = nil
    if #entries > 0 then
        remaining = math.max(0, INSTANCE_ENTRY_WINDOW - (now - entries[1].enteredAt))
    end
    return #entries, remaining
end

local function FormatInstanceEntryTime(seconds)
    local minutes = math.ceil(math.max(0, seconds or 0) / 60)
    local hours = math.floor(minutes / 60)
    local remainingMinutes = minutes % 60
    if hours > 0 then
        return string.format("%dh %02dm", hours, remainingMinutes)
    end
    return string.format("%d min", minutes)
end

local function GetInstanceEntryTimeColor(remaining)
    local roundedRemaining = math.ceil(math.max(0, remaining or 0) / 60) * 60
    local progress = math.max(0, math.min(1, roundedRemaining / INSTANCE_ENTRY_WINDOW))
    local r, g
    if progress <= 0.5 then
        r = progress * 2
        g = 1
    else
        r = 1
        g = (1 - progress) * 2
    end
    return string.format("%02x%02x00",
        math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5))
end

local function FormatGroupSizeText(groupSize)
    if not groupSize or groupSize <= 1 then
        return L("tooltipSolo")
    end
    return tostring(groupSize)
end

badge:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
    SkinTooltipElvUI(GameTooltip)
    if lastInfo.instName and lastInfo.instName ~= "" then
        GameTooltip:AddDoubleLine(L("tooltipInstance"), lastInfo.instName, 0.8, 0.8, 0.8, 1, 1, 1)
    end
    if lastInfo.diffName and lastInfo.diffName ~= "" then
        local hex = lastInfo.diffColor or "ffffff"
        GameTooltip:AddDoubleLine(L("tooltipDifficulty"), ("|cff%s%s|r"):format(hex, lastInfo.diffName), 0.8, 0.8, 0.8, 1, 1, 1)
    end
    GameTooltip:AddDoubleLine(L("tooltipGroupSize"), FormatGroupSizeText(lastInfo.groupSize), 0.8, 0.8, 0.8, 1, 1, 1)
    if ELVUI_ALM.trackInstanceEntries ~= false then
        local instanceCount, nextUnlock = GetInstanceEntryInfo()
        GameTooltip:AddLine(" ")
        GameTooltip:AddDoubleLine(
            L("tooltipInstanceLimit"),
            string.format("%d/%d", instanceCount, INSTANCE_ENTRY_LIMIT),
            0.8, 0.8, 0.8, 1, 1, 1
        )
        if nextUnlock then
            local color = GetInstanceEntryTimeColor(nextUnlock)
            GameTooltip:AddDoubleLine(
                L("tooltipInstanceUnlock"),
                ("|cff%s%s|r"):format(color, FormatInstanceEntryTime(nextUnlock)),
                0.8, 0.8, 0.8, 1, 1, 1
            )
        else
            GameTooltip:AddDoubleLine(
                L("tooltipInstanceUnlock"),
                ("|cff00ff00%s|r"):format(L("tooltipInstanceReady")),
                0.8, 0.8, 0.8, 1, 1, 1
            )
        end
    end
    GameTooltip:Show()
end)

badge:SetScript("OnLeave", function()
    GameTooltip:Hide()
end)

badge:SetScript("OnMouseUp", function(_, button)
    if button == "RightButton" then
        OpenElvUIOptions()
    end
end)

badge:RegisterEvent("PLAYER_ENTERING_WORLD")
badge:RegisterEvent("PLAYER_DIFFICULTY_CHANGED")
badge:RegisterEvent("INSTANCE_GROUP_SIZE_CHANGED")
badge:RegisterEvent("CHALLENGE_MODE_START")
badge:RegisterEvent("ZONE_CHANGED_NEW_AREA")
badge:RegisterEvent("GROUP_ROSTER_UPDATE")
badge:RegisterEvent("CHAT_MSG_SYSTEM")

local function IsInstanceLimitMessage(message)
    if type(message) ~= "string" then return false end
    local expected = _G.ERR_TOO_MANY_INSTANCES
    if type(expected) == "string" and expected ~= "" and message == expected then
        return true
    end
    local lowered = string.lower(message)
    return string.find(lowered, "too many instances", 1, true) ~= nil
        or string.find(lowered, "entered too many", 1, true) ~= nil
        or string.find(lowered, "zbyt wielu instancji", 1, true) ~= nil
        or string.find(lowered, "zbyt wiele instancji", 1, true) ~= nil
end

local function NotifyInstanceLimit()
    EnsureDB()
    if ELVUI_ALM.trackInstanceEntries == false then return end
    local count, nextUnlock = GetInstanceEntryInfo()
    local remainingText
    local messageTemplate
    if nextUnlock then
        local color = GetInstanceEntryTimeColor(nextUnlock)
        remainingText = ("|cff%s%s|r"):format(color, FormatInstanceEntryTime(nextUnlock))
        messageTemplate = L("chatInstanceLimitTimer")
    else
        remainingText = "|cff00ff00" .. L("tooltipInstanceReady") .. "|r"
        messageTemplate = L("chatInstanceLimitReady")
    end
    local message = messageTemplate:format(count, INSTANCE_ENTRY_LIMIT, remainingText)
    if DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage("|cff00b3ff[Add Little More]|r " .. message)
    end
end

badge:SetScript("OnEvent", function(_, event, message)
    if event == "CHAT_MSG_SYSTEM" then
        if IsInstanceLimitMessage(message) then
            NotifyInstanceLimit()
        end
        return
    end
    if event == "PLAYER_ENTERING_WORLD" then
        if ELVUI_ALM.trackInstanceEntries == false then
            UpdateTag(true)
            return
        end
        C_Timer.After(0.5, function()
            if ELVUI_ALM.trackInstanceEntries == false then return end
            TrackInstanceEntry()
            UpdateTag(true)
        end)
        return
    end
    UpdateTag(event == "ZONE_CHANGED_NEW_AREA")
end)

local YARDS_TO_METERS = 0.9144
local YARDS_TO_INCHES = 36

local pinFrame = CreateFrame("Frame", "MDT_MapPinFrame", UIParent)
pinFrame:SetSize(1, 1)
pinFrame:SetFrameStrata("MEDIUM")
pinFrame:SetFrameLevel(150)
pinFrame:Show()

local pinText = nil
local hookedNativeFrame = nil
local lastDisplayedString = ""
local pinTicker = 0
local UpdatePinDistance
local RefreshPinDistance
local UpdatePinPolling

local function GetNativePinText()
    local frame = _G.SuperTrackedFrame
    if not frame then return nil end
    if frame.IsForbidden then
        local ok, forbidden = pcall(frame.IsForbidden, frame)
        if not ok or forbidden then return nil end
    end
    return frame.DistanceText
end

local function GetMapPinDistanceYards()
    if C_Navigation and C_Navigation.GetDistance then
        local ok, distance = pcall(C_Navigation.GetDistance)
        if ok and type(distance) == "number" and distance >= 0 and distance < 1e8 then
            return distance
        end
    end
    if C_Map and C_Map.HasUserWaypoint and C_Map.GetUserWaypointDistance then
        local okHas, hasWaypoint = pcall(C_Map.HasUserWaypoint)
        if okHas and hasWaypoint then
            local okDistance, distance = pcall(C_Map.GetUserWaypointDistance)
            if okDistance and type(distance) == "number" and distance >= 0 and distance < 1e8 then
                return distance
            end
        end
    end
    if C_SuperTrack and C_SuperTrack.GetSuperTrackedQuestID
        and C_QuestLog and C_QuestLog.GetDistanceSqToQuest then
        local okQuest, questID = pcall(C_SuperTrack.GetSuperTrackedQuestID)
        if okQuest and type(questID) == "number" and questID > 0 then
            local okDistance, distanceSq = pcall(C_QuestLog.GetDistanceSqToQuest, questID)
            if okDistance and type(distanceSq) == "number" and distanceSq >= 0 and distanceSq < 1e16 then
                return math.sqrt(distanceSq)
            end
        end
    end

    return nil
end

local function FormatPinDistance(yards)
    if type(yards) ~= "number" or yards < 0 then
        return nil
    end

    local colorHex = tostring((ELVUI_ALM and ELVUI_ALM.pinColor) or "ffd100")
    if not colorHex:match("^%x%x%x%x%x%x$") then
        colorHex = "ffd100"
    end
    local showUnit = (ELVUI_ALM == nil or ELVUI_ALM.showPinUnit ~= false)

    if (ELVUI_ALM and ELVUI_ALM.pinUnit) == "inches" then
        local value = math.floor((yards * YARDS_TO_INCHES) + 0.5)
        local suffix = showUnit and L("pinUnitInchesShort") or ""
        return ("|cff%s%d%s|r"):format(colorHex, value, suffix)
    end

    local value = math.floor((yards * YARDS_TO_METERS) + 0.5)
    local suffix = showUnit and L("pinUnitMetersShort") or ""
    return ("|cff%s%d%s|r"):format(colorHex, value, suffix)
end

local function ApplyNativePinStyle(fontString)
    if not fontString then return end
    ApplyPinFont(fontString, ELVUI_ALM.pinFontSize or 12, ELVUI_ALM.outline or "OUTLINE")
end

local function IsNativePinVisible(frame)
    if not frame then return false end
    if frame.IsForbidden then
        local ok, forbidden = pcall(frame.IsForbidden, frame)
        if not ok or forbidden then return false end
    end
    if frame.IsVisible then
        local ok, visible = pcall(frame.IsVisible, frame)
        if ok and not visible then return false end
    elseif frame.IsShown then
        local ok, shown = pcall(frame.IsShown, frame)
        if ok and not shown then return false end
    end
    return true
end

UpdatePinDistance = function()
    if not ELVUI_ALM then return false end

    local frame = _G.SuperTrackedFrame
    local distanceText = GetNativePinText()
    if not frame or not distanceText then return false end
    pinText = distanceText

    if not ELVUI_ALM.showPinDistance then
        if distanceText.Hide then
            pcall(distanceText.Hide, distanceText)
        end
        lastDisplayedString = ""
        return false
    end

    ApplyNativePinStyle(distanceText)

    local yards = GetMapPinDistanceYards()
    if yards == nil then
        local currentText = distanceText.GetText and distanceText:GetText() or ""
        if currentText ~= "" then
            lastDisplayedString = currentText
        end
        return false
    end

    local formatted = FormatPinDistance(yards)
    if not formatted then return false end

    local currentText = distanceText.GetText and distanceText:GetText() or ""
    if formatted ~= lastDisplayedString or currentText ~= formatted then
        lastDisplayedString = formatted
        SafeSetPinText(distanceText, formatted, ELVUI_ALM.pinFontSize or 12, ELVUI_ALM.outline or "OUTLINE")
    end

    if IsNativePinVisible(frame) and distanceText.Show then
        pcall(distanceText.Show, distanceText)
    end

    return true
end

local function HookNativePinFrame()
    local frame = _G.SuperTrackedFrame
    if not frame then return false end

    local distanceText = GetNativePinText()
    if not distanceText then return false end
    pinText = distanceText
    ApplyNativePinStyle(distanceText)

    if hookedNativeFrame ~= frame and hooksecurefunc and type(frame.UpdateDistanceText) == "function" then
        local ok = pcall(hooksecurefunc, frame, "UpdateDistanceText", function()
            if UpdatePinDistance then
                UpdatePinDistance()
            end
        end)
        if ok then
            hookedNativeFrame = frame
        end
    end

    return true
end

RefreshPinDistance = function()
    HookNativePinFrame()

    local frame = _G.SuperTrackedFrame
    if frame and type(frame.UpdateDistanceText) == "function" then
        pcall(frame.UpdateDistanceText, frame)
    end
    UpdatePinDistance()
    if UpdatePinPolling then
        UpdatePinPolling()
    end
end

pinFrame:RegisterEvent("ADDON_LOADED")
pinFrame:RegisterEvent("USER_WAYPOINT_UPDATED")
pinFrame:RegisterEvent("SUPER_TRACKING_CHANGED")
pinFrame:RegisterEvent("PLAYER_LOGIN")
pinFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
pinFrame:RegisterEvent("ZONE_CHANGED_NEW_AREA")
pinFrame:SetScript("OnEvent", function(_, event, loadedName)
    if event == "ADDON_LOADED" then
        if loadedName == "Blizzard_QuestNavigation" or loadedName == "ElvUI" or loadedName == ADDON_NAME then
            RefreshPinDistance()
        end
    else
        RefreshPinDistance()
    end
end)

local pinOnUpdateActive = false

local function PinFrame_OnUpdate(_, elapsed)
    pinTicker = pinTicker + elapsed
    if pinTicker >= 0.5 then
        pinTicker = 0
        RefreshPinDistance()
    end
end

UpdatePinPolling = function()
    local hooked = hookedNativeFrame ~= nil and hookedNativeFrame == _G.SuperTrackedFrame
    local needsPolling = not hooked
    if needsPolling == pinOnUpdateActive then return end
    pinOnUpdateActive = needsPolling
    pinFrame:SetScript("OnUpdate", needsPolling and PinFrame_OnUpdate or nil)
end
UpdatePinPolling()

local function GetRequiredDeleteWord()
    if type(DELETE_ITEM_CONFIRM_STRING) == "string" and DELETE_ITEM_CONFIRM_STRING ~= "" then
        return DELETE_ITEM_CONFIRM_STRING
    end
    return "DELETE"
end

local function PopupRequiresTypedWord(popup)
    if not popup then return false end
    local which = popup.which
    if which ~= "DELETE_GOOD_ITEM" and which ~= "DELETE_QUEST_ITEM" and which ~= "DELETE_GOOD_QUEST_ITEM" then
        return false
    end
    local editBox = popup.editBox or (popup.GetName and _G[popup:GetName() .. "EditBox"])
    if not editBox then
        return false
    end
    return true
end

local function ApplyWoWFontToDeleteButton(btn)
    if not btn then return end
    local fs = btn:GetFontString()
    if fs then
        ApplyWoWFont(fs, 12, "OUTLINE")
    end
end

local function SetDeleteButtonColor(btn, isConfirmed)
    if not btn then return end
    local reqWord = GetRequiredDeleteWord()
    local fs = btn:GetFontString()
    if isConfirmed then
        SafeSetText(fs, "|cff1eff00" .. reqWord .. "|r", 12, "OUTLINE")
    else
        SafeSetText(fs, "|cffff3838" .. reqWord .. "|r", 12, "OUTLINE")
    end
    if btn.SetBackdropBorderColor then
        if _G.ElvUI then
            local E = unpack(_G.ElvUI)
            if E and E.media and E.media.bordercolor then
                btn:SetBackdropBorderColor(unpack(E.media.bordercolor))
                return
            end
        end
        btn:SetBackdropBorderColor(0.25, 0.25, 0.25, 1)
    end
end

local function FillDeleteBox(popup)
    if not popup then return end
    local editBox = popup.editBox or (popup.GetName and _G[popup:GetName() .. "EditBox"])
    local button1 = popup.button1 or (popup.GetName and _G[popup:GetName() .. "Button1"])
    local reqWord = GetRequiredDeleteWord()

    if editBox then
        editBox:SetText(reqWord)
        editBox:ClearFocus()
    end
    if button1 then
        button1:Enable()
    end
    if popup._mdtDeleteBtn then
        SetDeleteButtonColor(popup._mdtDeleteBtn, true)
    end
end

local function PositionDeleteLayout(popup, btn, editBox)
    local button1 = popup.button1 or (popup.GetName and _G[popup:GetName() .. "Button1"])
    local button2 = popup.button2 or (popup.GetName and _G[popup:GetName() .. "Button2"])

    if editBox then
        editBox:Hide()
        editBox:ClearFocus()
    end

    if button1 and button2 then
        button1:ClearAllPoints()
        button1:SetPoint("BOTTOMRIGHT", popup, "BOTTOM", -6, 12)
        button2:ClearAllPoints()
        button2:SetPoint("BOTTOMLEFT", popup, "BOTTOM", 6, 12)
    end

    if btn then
        btn:ClearAllPoints()
        if button1 then
            btn:SetPoint("BOTTOM", popup, "BOTTOM", 0, 42)
        elseif editBox then
            btn:SetPoint("CENTER", editBox, "CENTER", 0, -6)
        end
    end
end

local MDT_DELETE_POPUP_WIDTH = 360

local function KeepDeletePopupCompact(popup)
    if not popup or not popup.GetWidth or not popup.SetWidth then return end

    local currentWidth = popup:GetWidth()
    if type(currentWidth) ~= "number" or currentWidth <= MDT_DELETE_POPUP_WIDTH then
        return
    end
    local previousMax = tonumber(popup.maxWidthSoFar) or 0
    popup.maxWidthSoFar = math.max(previousMax, currentWidth)
    popup:SetWidth(MDT_DELETE_POPUP_WIDTH)

    local text = popup.text or (popup.GetName and _G[popup:GetName() .. "Text"])
    if text and text.SetWordWrap then
        text:SetWordWrap(true)
    end
    if type(StaticPopup_Resize) == "function" and popup.which then
        pcall(StaticPopup_Resize, popup, popup.which)
    end
end

local function SetupWindToolsDelete(popup)
    if not popup then return end

    local editBox = popup.editBox or (popup.GetName and _G[popup:GetName() .. "EditBox"])

    if not ELVUI_ALM.quickDelete or not PopupRequiresTypedWord(popup) then
        if popup._mdtDeleteBtn then
            popup._mdtDeleteBtn:Hide()
        end
        return
    end

    local reqWord = GetRequiredDeleteWord()

    if not popup._mdtDeleteBtn and editBox then
        local btn = CreateFrame("Button", popup:GetName() .. "_MDTWindDeleteBtn", popup, "UIPanelButtonTemplate")
        btn:SetSize(130, 22)
        SkinButtonElvUI(btn)

        btn:SetScript("OnClick", function()
            FillDeleteBox(popup)
        end)
        btn:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            SkinTooltipElvUI(GameTooltip)
            GameTooltip:AddLine(L("deleteTooltipTitle"), 1, 0.82, 0)
            GameTooltip:AddLine(L("deleteTooltipDesc"):format(GetRequiredDeleteWord()), 0.9, 0.9, 0.9, true)
            GameTooltip:Show()
        end)
        btn:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        popup._mdtDeleteBtn = btn
    end

    if popup._mdtDeleteBtn then
        SkinButtonElvUI(popup._mdtDeleteBtn)
        ApplyWoWFontToDeleteButton(popup._mdtDeleteBtn)
        local currentTxt = strtrim((editBox and editBox:GetText()) or "")
        local alreadyTyped = (strupper(currentTxt) == strupper(reqWord))
        SetDeleteButtonColor(popup._mdtDeleteBtn, alreadyTyped)
        popup._mdtDeleteBtn:Show()
        PositionDeleteLayout(popup, popup._mdtDeleteBtn, editBox)
        KeepDeletePopupCompact(popup)
    end
end

local function RefreshAllPopups()
    if not StaticPopup_ForEachShownDialog then return end
    StaticPopup_ForEachShownDialog(function(popup)
        SetupWindToolsDelete(popup)
    end)
end

if hooksecurefunc and _G.StaticPopup_Show then
    hooksecurefunc("StaticPopup_Show", function()
        C_Timer.After(0, RefreshAllPopups)
    end)
end

local delWatcher = CreateFrame("Frame")
delWatcher:RegisterEvent("DELETE_ITEM_CONFIRM")
delWatcher:SetScript("OnEvent", function()
    C_Timer.After(0, RefreshAllPopups)
end)

local function HexToRGB(hex)
    hex = (hex or "ffffff"):gsub("#", "")
    if #hex ~= 6 then return 1, 1, 1 end
    local r = tonumber(hex:sub(1, 2), 16) or 255
    local g = tonumber(hex:sub(3, 4), 16) or 255
    local b = tonumber(hex:sub(5, 6), 16) or 255
    return r / 255, g / 255, b / 255
end

local function RGBToHex(r, g, b)
    return string.format("%02x%02x%02x",
        math.floor((r or 1) * 255 + 0.5),
        math.floor((g or 1) * 255 + 0.5),
        math.floor((b or 1) * 255 + 0.5)
    )
end

local function SetCustomColor(diffID, r, g, b)
    EnsureDB()
    ELVUI_ALM.customDiffs[diffID] = ELVUI_ALM.customDiffs[diffID] or {}
    ELVUI_ALM.customDiffs[diffID].color = RGBToHex(r, g, b)
    UpdateTag()
end

local elvuiPluginRegistered = false

local function BuildOptionsTable()
    local diffArgs = {
        hideBlizzardDiff = {
            order = 1,
            type = "toggle",
            width = "full",
            name = L("hideBlizzardDiff"),
            get = function() EnsureDB(); return ELVUI_ALM.hideBlizzardDiff end,
            set = function(_, val)
                EnsureDB()
                ELVUI_ALM.hideBlizzardDiff = val
                if val then
                    SuppressDefaultDifficulty()
                else
                    print("|cff00b3ff[Add Little More]|r " .. L("reloadRequired"))
                end
            end,
        },
        trackInstanceEntries = {
            order = 3,
            type = "toggle",
            width = "full",
            name = L("trackInstanceEntries"),
            desc = L("trackInstanceEntriesDesc"),
            get = function() EnsureDB(); return ELVUI_ALM.trackInstanceEntries ~= false end,
            set = function(_, val)
                EnsureDB()
                ELVUI_ALM.trackInstanceEntries = not not val
                if not val then
                    ELVUI_ALM.instanceEntries = {}
                end
            end,
        },
        fontSize = {
            order = 4,
            type = "range",
            name = L("fontSize"),
            min = 8,
            max = 28,
            step = 1,
            get = function() EnsureDB(); return ELVUI_ALM.fontSize or 12 end,
            set = function(_, val)
                EnsureDB()
                ELVUI_ALM.fontSize = val
                ApplyStyle()
            end,
        },
        resetDifficulty = {
            order = 5,
            type = "execute",
            name = L("resetDifficulty"),
            func = function()
                EnsureDB()
                ELVUI_ALM.point = DEFAULTS.point
                ELVUI_ALM.relPoint = DEFAULTS.relPoint
                ELVUI_ALM.x = DEFAULTS.x
                ELVUI_ALM.y = DEFAULTS.y
                ELVUI_ALM.fontSize = DEFAULTS.fontSize
                ELVUI_ALM.hideBlizzardDiff = DEFAULTS.hideBlizzardDiff
                ELVUI_ALM.customDiffs = {}
                ELVUI_ALM.trackInstanceEntries = DEFAULTS.trackInstanceEntries
                ELVUI_ALM.instanceEntries = {}
                UpdateTag()
            end,
        },
        tagsHeader = {
            order = 6,
            type = "header",
            name = L("tagsHeader"),
        },
    }

    for idx, diffID in ipairs(DIFF_ORDER) do
        local baseOrder = 10 + (idx * 10)
        local labelText = GetDiffLabel(diffID)
        diffArgs["tag_" .. diffID] = {
            order = baseOrder,
            type = "input",
            name = labelText,
            get = function()
                return GetDiffConfig(diffID).tag
            end,
            set = function(_, val)
                EnsureDB()
                ELVUI_ALM.customDiffs[diffID] = ELVUI_ALM.customDiffs[diffID] or {}
                ELVUI_ALM.customDiffs[diffID].tag = strtrim(val or "")
                UpdateTag()
            end,
        }
        diffArgs["color_" .. diffID] = {
            order = baseOrder + 1,
            type = "color",
            name = labelText,
            hasAlpha = false,
            get = function()
                return HexToRGB(GetDiffConfig(diffID).color)
            end,
            set = function(_, r, g, b)
                SetCustomColor(diffID, r, g, b)
            end,
        }
    end

    return {
        order = 999,
        type = "group",
        name = "|cff00b3ffAdd Little More|r",
        childGroups = "tab",
        args = {
            difficulty = {
                order = 1,
                type = "group",
                name = L("tabDifficulty"),
                args = diffArgs,
            },
            delete = {
                order = 2,
                type = "group",
                name = L("tabDelete"),
                args = {
                    quickDelete = {
                        order = 1,
                        type = "toggle",
                        width = "full",
                        name = L("quickDelete"),
                        get = function() EnsureDB(); return ELVUI_ALM.quickDelete end,
                        set = function(_, val)
                            EnsureDB()
                            ELVUI_ALM.quickDelete = val
                            RefreshAllPopups()
                        end,
                    },
                },
            },
            mappin = {
                order = 3,
                type = "group",
                name = L("tabMapPin"),
                args = {
                    showPinDistance = {
                        order = 1,
                        type = "toggle",
                        width = "full",
                        name = L("showPinDistance"),
                        get = function() EnsureDB(); return ELVUI_ALM.showPinDistance end,
                        set = function(_, val)
                            EnsureDB()
                            ELVUI_ALM.showPinDistance = not not val
                            RefreshPinDistance()
                        end,
                    },
                    showPinUnit = {
                        order = 2,
                        type = "toggle",
                        width = "full",
                        name = L("showPinUnit"),
                        get = function() EnsureDB(); return ELVUI_ALM.showPinUnit ~= false end,
                        set = function(_, val)
                            EnsureDB()
                            ELVUI_ALM.showPinUnit = not not val
                            lastDisplayedString = ""
                            RefreshPinDistance()
                        end,
                    },
                    pinUnit = {
                        order = 3,
                        type = "select",
                        name = L("pinUnitLabel"),
                        values = {
                            meters = L("pinUnitMeters"),
                            inches = L("pinUnitInches"),
                        },
                        get = function()
                            EnsureDB()
                            return ELVUI_ALM.pinUnit or "meters"
                        end,
                        set = function(_, val)
                            EnsureDB()
                            ELVUI_ALM.pinUnit = (val == "inches") and "inches" or "meters"
                            lastDisplayedString = ""
                            RefreshPinDistance()
                        end,
                    },
                    pinFontKey = {
                        order = 3.5,
                        type = "select",
                        name = L("pinFontName"),
                        values = GetPinFontValues,
                        get = function()
                            EnsureDB()
                            return ELVUI_ALM.pinFontKey or "__WOW_DEFAULT__"
                        end,
                        set = function(_, val)
                            EnsureDB()
                            ELVUI_ALM.pinFontKey = val or "__WOW_DEFAULT__"
                            lastDisplayedString = ""
                            ApplyPinFont(pinText, ELVUI_ALM.pinFontSize or 12, ELVUI_ALM.outline or "OUTLINE")
                            RefreshPinDistance()
                        end,
                    },
                    pinFontSize = {
                        order = 4,
                        type = "range",
                        name = L("pinFontSize"),
                        min = 8,
                        max = 28,
                        step = 1,
                        get = function() EnsureDB(); return ELVUI_ALM.pinFontSize or 12 end,
                        set = function(_, val)
                            EnsureDB()
                            ELVUI_ALM.pinFontSize = val
                            lastDisplayedString = ""
                            ApplyPinFont(pinText, val, ELVUI_ALM.outline or "OUTLINE")
                            RefreshPinDistance()
                        end,
                    },
                    pinColor = {
                        order = 5,
                        type = "color",
                        name = L("pinColor"),
                        hasAlpha = false,
                        get = function()
                            EnsureDB()
                            return HexToRGB(ELVUI_ALM.pinColor)
                        end,
                        set = function(_, r, g, b)
                            EnsureDB()
                            ELVUI_ALM.pinColor = RGBToHex(r, g, b)
                            lastDisplayedString = ""
                            RefreshPinDistance()
                        end,
                    },
                    resetMapPin = {
                        order = 6,
                        type = "execute",
                        name = L("resetMapPin"),
                        func = function()
                            EnsureDB()
                            ELVUI_ALM.showPinDistance = DEFAULTS.showPinDistance
                            ELVUI_ALM.showPinUnit = DEFAULTS.showPinUnit
                            ELVUI_ALM.pinUnit = DEFAULTS.pinUnit
                            ELVUI_ALM.pinFontKey = DEFAULTS.pinFontKey
                            ELVUI_ALM.pinFontSize = DEFAULTS.pinFontSize
                            ELVUI_ALM.pinColor = DEFAULTS.pinColor
                            ELVUI_ALM.pinOffsetY = DEFAULTS.pinOffsetY
                            lastDisplayedString = ""
                            ApplyPinFont(pinText, ELVUI_ALM.pinFontSize, ELVUI_ALM.outline or "OUTLINE")
                            RefreshPinDistance()
                        end,
                    },
                },
            },
            skins = {
                order = 4,
                type = "group",
                name = L("tabSkins"),
                args = {
                    skinVehicleExitButton = {
                        order = 1,
                        type = "toggle",
                        width = "full",
                        name = L("skinVehicleExitButton"),
                        get = function() EnsureDB(); return ELVUI_ALM.skinVehicleExitButton ~= false end,
                        set = function(_, val)
                            EnsureDB()
                            ELVUI_ALM.skinVehicleExitButton = not not val
                            if val then
                                HookVehicleExitButtonSkin()
                            end
                        end,
                    },
                },
            },
            language = {
                order = 5,
                type = "group",
                name = L("tabLanguage"),
                args = {
                    language = {
                        order = 1,
                        type = "select",
                        name = L("languageLabel"),
                        values = {
                            en = "English",
                            pl = "Polski",
                        },
                        get = function()
                            EnsureDB()
                            return ELVUI_ALM.language or "en"
                        end,
                        set = function(_, val)
                            EnsureDB()
                            ELVUI_ALM.language = (val == "pl") and "pl" or "en"
                            lastDisplayedString = ""
                            UpdateTag()
                            RefreshPinDistance()
                            if _G.ElvUI then
                                local E = unpack(_G.ElvUI)
                                if E and E.Options and E.Options.args then
                                    E.Options.args.AddLittleMoreElvUI = BuildOptionsTable()
                                    local AceConfigRegistry = _G.LibStub and _G.LibStub("AceConfigRegistry-3.0", true)
                                    if AceConfigRegistry then
                                        AceConfigRegistry:NotifyChange("ElvUI")
                                    end
                                end
                            end
                        end,
                    },
                },
            },
        },
    }
end

local function RegisterElvUIOptions()
    if elvuiPluginRegistered or not _G.ElvUI then return end
    local E = unpack(_G.ElvUI)
    local EP = _G.LibStub and _G.LibStub("LibElvUIPlugin-1.0", true)

    local function createMinimapMover()
        if not E or not E.CreateMover or badge._almMoverCreated then return end
        E:CreateMover(
            badge,
            "AddLittleMoreMinimapIndicatorMover",
            L("instanceIndicator"),
            nil,
            nil,
            nil,
            "ALL",
            function()
                local point, _, relPoint, x, y = badge:GetPoint(1)
                if point then
                    ELVUI_ALM.point = point
                    ELVUI_ALM.relPoint = relPoint or point
                    ELVUI_ALM.x = math.floor((x or 0) + 0.5)
                    ELVUI_ALM.y = math.floor((y or 0) + 0.5)
                end
            end,
            nil
        )
        badge._almMoverCreated = true
    end

    local function applyOptions()
        if E and E.Options and E.Options.args then
            E.Options.args.AddLittleMoreElvUI = BuildOptionsTable()
        end
        createMinimapMover()
    end

    if EP and EP.RegisterPlugin then
        EP:RegisterPlugin(ADDON_NAME, applyOptions)
        elvuiPluginRegistered = true
    elseif E and E.Options and E.Options.args then
        applyOptions()
        elvuiPluginRegistered = true
    end
end

local initFrame = CreateFrame("Frame")
initFrame:RegisterEvent("ADDON_LOADED")
initFrame:RegisterEvent("PLAYER_LOGIN")
initFrame:RegisterEvent("PLAYER_ENTERING_WORLD")

initFrame:SetScript("OnEvent", function(_, event, loadedName)
    if event == "ADDON_LOADED" then
        if loadedName == ADDON_NAME then
            EnsureDB()
            RegisterElvUIOptions()
            UpdateTag(true)
            HookVehicleExitButtonSkin()
        elseif loadedName == "ElvUI" then
            RegisterElvUIOptions()
            UpdateTag(true)
            HookVehicleExitButtonSkin()
        elseif loadedName == "Blizzard_MainMenuBar" or loadedName == "Blizzard_ActionBar" then
            HookVehicleExitButtonSkin()
        end
        return
    end

    RegisterElvUIOptions()
    if event == "PLAYER_LOGIN" then
        UpdateTag(true)
    end
end)

SLASH_MDTPININFO1 = "/mdtpininfo"
SlashCmdList["MDTPININFO"] = function()
    local navFrame = (C_Navigation and C_Navigation.GetFrame) and C_Navigation.GetFrame() or nil
    local stFrame = _G.SuperTrackedFrame
    local hasValid = (C_Navigation and C_Navigation.HasValidScreenPosition) and C_Navigation.HasValidScreenPosition() or nil
    local navDist = (C_Navigation and C_Navigation.GetDistance) and C_Navigation.GetDistance() or nil
    local hasWp = (C_Map and C_Map.HasUserWaypoint) and C_Map.HasUserWaypoint() or nil
    print("|cff00ccff[Add Little More pininfo]|r hasValid=" .. tostring(hasValid) .. " dist=" .. tostring(navDist) .. " hasWp=" .. tostring(hasWp))
    local function dumpFrame(label, f)
        if not f then
            print(label .. ": nil")
            return
        end
        local name = (f.GetName and f:GetName()) or "<anon>"
        local shown = f.IsShown and f:IsShown()
        local vis = f.IsVisible and f:IsVisible()
        local alpha = f.GetAlpha and f:GetAlpha()
        local effAlpha = f.GetEffectiveAlpha and f:GetEffectiveAlpha()
        local cx, cy = f.GetCenter and f:GetCenter()
        local numReg = f.GetNumRegions and f:GetNumRegions() or 0
        local numCh = f.GetNumChildren and f:GetNumChildren() or 0
        print(string.format("%s (%s): shown=%s vis=%s a=%.2f ea=%.2f c=%s,%s reg=%d ch=%d",
            label, tostring(name), tostring(shown), tostring(vis), tonumber(alpha) or -1, tonumber(effAlpha) or -1,
            tostring(math.floor(cx or 0)), tostring(math.floor(cy or 0)), numReg, numCh))
        if f.GetRegions then
            local regs = { f:GetRegions() }
            for i, r in ipairs(regs) do
                if r then
                    local rType = r.GetObjectType and r:GetObjectType() or "?"
                    local rName = r.GetName and r:GetName() or "<anon>"
                    local rShown = r.IsShown and r:IsShown()
                    local rAlpha = r.GetAlpha and r:GetAlpha()
                    local atlas = (r.GetAtlas and r:GetAtlas()) or ""
                    print(string.format("  reg[%d] %s (%s): shown=%s a=%.2f atlas=%s",
                        i, rType, tostring(rName), tostring(rShown), tonumber(rAlpha) or -1, tostring(atlas)))
                end
            end
        end
    end
    dumpFrame("NavFrame", navFrame)
    dumpFrame("SuperTrackedFrame", stFrame)
end

SLASH_MDTPININFO2 = "/mdtpinstate"
SlashCmdList["MDTPINSTATE"] = function()
    local frame = _G.SuperTrackedFrame
    local distanceText = frame and frame.DistanceText
    local distance = GetMapPinDistanceYards()
    local shown = distanceText and distanceText.IsShown and distanceText:IsShown() or false
    local frameVisible = frame and frame.IsVisible and frame:IsVisible() or false
    local clamped = frame and frame.isClamped or false
    local value = distanceText and distanceText.GetText and distanceText:GetText() or ""
    print(string.format(
        "|cff00ccff[Add Little More state]|r enabled=%s frame=%s frameVisible=%s clamped=%s textObject=%s textShown=%s distance=%s text=%s",
        tostring(ELVUI_ALM and ELVUI_ALM.showPinDistance),
        tostring(frame ~= nil),
        tostring(frameVisible),
        tostring(clamped),
        tostring(distanceText ~= nil),
        tostring(shown),
        tostring(distance),
        tostring(value)
    ))
end

SLASH_ALMVEHICLE1 = "/almvehicle"
SlashCmdList["ALMVEHICLE"] = function()
    local button = _G.MainMenuBarVehicleLeaveButton
    local prefix = "|cff00ccff[Add Little More vehicle]|r "
    if not button then
        print(prefix .. "MainMenuBarVehicleLeaveButton = nil")
        return
    end

    local normal = button:GetNormalTexture()
    local coords = normal and { normal:GetTexCoord() } or {}
    local possessVisible = C_ActionBar and C_ActionBar.IsPossessBarVisible and C_ActionBar.IsPossessBarVisible()
    local bar1 = _G.ElvUI_Bar1
    local bar1Button12 = _G.ElvUI_Bar1Button12

    print(string.format(
        "%sonTaxi=%s canExit=%s shown=%s skinned=%s hooked=%s backdrop=%s backdropShown=%s hover=%s possessBar=%s",
        prefix,
        tostring(UnitOnTaxi and UnitOnTaxi("player")),
        tostring(CanExitVehicle and CanExitVehicle()),
        tostring(button:IsShown()),
        tostring(button._almVehicleExitSkinned),
        tostring(button._almVehicleExitHooked),
        tostring(button.backdrop ~= nil),
        tostring(button.backdrop and button.backdrop:IsShown()),
        tostring(button.hover ~= nil),
        tostring(possessVisible)
    ))
    print(string.format(
        "%snormalTexCoord(left,top)=%s,%s size=%s alpha=%s | ElvUI_Bar1 state=%s Bar1Button12 shown=%s",
        prefix,
        tostring(coords[1]), tostring(coords[2]),
        tostring(button:GetWidth()),
        tostring(button:GetAlpha()),
        tostring(bar1 and bar1:GetAttribute("state")),
        tostring(bar1Button12 and bar1Button12:IsShown())
    ))
end
