local ADDON_NAME = ...
local LOCALES = {
    en = {
        addonName = "Add Little More",
        instanceIndicator = "Instance Indicator",
        tabDifficulty = "Instance",
        tabDelete = "Delete",
        tabMapPin = "Map Pin",
        tabLanguage = "Other",
        languageHeader = "Language",
        githubHeader = "Reports and Updates",
        githubDesc = "You can report bugs and track updates on GitHub:",
        githubUrlLabel = "Copy and paste link (CTRL + C / CTRL + V)",
        tabSkins = "Skins",
        skinVehicleExitButton = "Vehicle / flight exit button",
        skinRareScannerButton = "RareScanner Addon",
        requiresRareScanner = "Requires the RareScanner addon to be enabled for this skin to work",
        skinAllTheThings = "All The Things Addon",
        requiresAllTheThings = "Requires the AllTheThings addon to be enabled for this skin to work",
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
        tabProfiles = "Profiles",
        testButton = "Test",
        testDifficulty = "Test difficulty",
        testName = "Test instance",
        tooltipInstanceTime = "Time in instance:",
        chatInstanceTime = "Time spent in %s was |cffffd100%s|r",
        profileExport = "Export the active profile (CTRL + A, CTRL + C)",
        profileImport = "Import a profile (paste the text and click Accept)",
        profileImported = "Imported profile: %s",
        profileImportError = "Invalid profile text",
        profileLibError = "Export and import libraries are not available",
        profileDesc = "Entry limit counter is shared by all profiles - The indicator position set with /moveui follows your ElvUI profile",
        profileCurrent = "Active profile",
        profileNew = "New profile",
        profileCopy = "Copy settings",
        profileCopyConfirm = "Overwrite the active profile with the selected one?",
        profileDelete = "Delete profile",
        profileDeleteConfirm = "Delete the selected profile?",
        reloadRequired = "Type /reload to restore the default Blizzard difficulty indicator",
    },
    pl = {
        addonName = "Add Little More",
        instanceIndicator = "Wskaźnik instancji",
        tabDifficulty = "Instancje",
        tabDelete = "Usuwanie",
        tabMapPin = "Map Pin",
        tabLanguage = "Inne",
        languageHeader = "Język",
        githubHeader = "Błędy i Aktualizacje",
        githubDesc = "Zgłaszać błędy oraz śledzić aktualizacje możesz na GitHubie",
        githubUrlLabel = "Skopiuj i wklej link (CTRL + C / CTRL + V)",
        tabSkins = "Stylowanie",
        skinVehicleExitButton = "Przycisk wyjścia z pojazdu / lotu",
        skinRareScannerButton = "RareScanner Addon",
        requiresRareScanner = "Do działania tego stylowania wymagany jest włączony addon RareScanner",
        skinAllTheThings = "All The Things Addon",
        requiresAllTheThings = "Do działania tego stylowania wymagany jest włączony dodatek AllTheThings",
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
        tabProfiles = "Profile",
        testButton = "Testuj",
        testDifficulty = "Testowany poziom trudności",
        testName = "Testowa instancja",
        tooltipInstanceTime = "Czas w instancji:",
        chatInstanceTime = "Czas spędzony w %s wyniósł |cffffd100%s|r",
        profileExport = "Eksport aktywnego profilu (CTRL + A, CTRL + C)",
        profileImport = "Import profilu (wklej tekst i kliknij Akceptuj)",
        profileImported = "Zaimportowano profil: %s",
        profileImportError = "Nieprawidłowy tekst profilu",
        profileLibError = "Biblioteki eksportu i importu są niedostępne",
        profileDesc = "Licznik limitu wejść do instancji jest wspólny dla wszystkich profili - Pozycja wskaźnika instancji ustawiona przez /moveui zależy od profilu ElvUI",
        profileCurrent = "Aktywny profil",
        profileNew = "Nowy profil",
        profileCopy = "Kopiuj ustawienia z",
        profileCopyConfirm = "Nadpisać aktywny profil wybranym?",
        profileDelete = "Usuń profil",
        profileDeleteConfirm = "Usunąć wybrany profil?",
        reloadRequired = "Wpisz /reload, aby przywrócić domyślny wskaźnik trudności Blizzarda",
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
    skinAllTheThings = true,
}

ELVUI_ALM = type(ELVUI_ALM) == "table" and ELVUI_ALM or {}

local Profiles = { defaultName = "Default" }

function Profiles.CopyValue(value)
    if type(value) ~= "table" then return value end
    local copy = {}
    for k, v in pairs(value) do
        copy[k] = Profiles.CopyValue(v)
    end
    return copy
end

function Profiles.Keys()
    local keys = { "skinRareScannerButton" }
    for key in pairs(DEFAULTS) do
        if key ~= "instanceEntries" then
            keys[#keys + 1] = key
        end
    end
    return keys
end

function Profiles.CharacterKey()
    return (UnitName("player") or "?") .. " - " .. (GetRealmName() or "?")
end

function Profiles.Snapshot()
    local data = {}
    for _, key in ipairs(Profiles.Keys()) do
        data[key] = Profiles.CopyValue(ELVUI_ALM[key])
    end
    return data
end

function Profiles.Store()
    ELVUI_ALM.profiles[ELVUI_ALM.activeProfile] = Profiles.Snapshot()
end

function Profiles.Load(name)
    local data = ELVUI_ALM.profiles[name]
    for _, key in ipairs(Profiles.Keys()) do
        local value = data[key]
        if value == nil then
            value = DEFAULTS[key]
        end
        if value ~= nil then
            ELVUI_ALM[key] = Profiles.CopyValue(value)
        end
    end
    ELVUI_ALM.activeProfile = name
    ELVUI_ALM.profileKeys[Profiles.CharacterKey()] = name
end

function Profiles.Init()
    if type(ELVUI_ALM.profiles) ~= "table" then ELVUI_ALM.profiles = {} end
    if type(ELVUI_ALM.profileKeys) ~= "table" then ELVUI_ALM.profileKeys = {} end
    if type(ELVUI_ALM.activeProfile) ~= "string" then
        ELVUI_ALM.activeProfile = Profiles.defaultName
    end
    Profiles.Store()
    if type(ELVUI_ALM.profiles[Profiles.defaultName]) ~= "table" then
        ELVUI_ALM.profiles[Profiles.defaultName] = Profiles.Snapshot()
    end
    local name = ELVUI_ALM.profileKeys[Profiles.CharacterKey()]
    if type(ELVUI_ALM.profiles[name]) ~= "table" then
        name = Profiles.defaultName
    end
    Profiles.Load(name)
end

local activeLocale = LOCALES.en

local function SyncActiveLocale()
    local lang = (type(ELVUI_ALM) == "table" and ELVUI_ALM.language) or "en"
    activeLocale = LOCALES[lang] or LOCALES.en
end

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
    SyncActiveLocale()
    if ELVUI_ALM.pinUnit ~= "meters" and ELVUI_ALM.pinUnit ~= "inches" then
        ELVUI_ALM.pinUnit = "meters"
    end
    if ELVUI_ALM.skinRareScannerButton == nil then
        local hasRS = false
        if C_AddOns and C_AddOns.DoesAddOnExist then
            hasRS = C_AddOns.DoesAddOnExist("RareScanner") == true
        elseif GetAddOnInfo then
            local name = GetAddOnInfo("RareScanner")
            hasRS = name ~= nil
        end
        if not hasRS then
            if C_AddOns and C_AddOns.IsAddOnLoaded then
                hasRS = C_AddOns.IsAddOnLoaded("RareScanner") == true
            elseif IsAddOnLoaded then
                hasRS = IsAddOnLoaded("RareScanner") == true
            end
        end
        ELVUI_ALM.skinRareScannerButton = hasRS or (_G.RARESCANNER_BUTTON ~= nil)
    end
    Profiles.Init()
    SyncActiveLocale()
    dbChecked = true
end

local function L(key)
    if not dbChecked then
        EnsureDB()
    end
    return activeLocale[key] or LOCALES.en[key] or key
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

local cachedPinFontValues = nil

local function GetPinFontValues()
    if cachedPinFontValues then
        return cachedPinFontValues
    end
    local values = {}
    for _, item in ipairs(GetAvailablePinFonts()) do
        values[item.key] = item.label
    end
    cachedPinFontValues = values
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

    for _, item in ipairs(BUILTIN_FONTS) do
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

local diffConfigCache = {}

local function GetDiffConfig(id)
    EnsureDB()
    local canonicalID = ID_ALIASES[id] or id
    local def = DEFAULT_DIFFS[canonicalID]
    if not def then return nil end
    local custom = ELVUI_ALM.customDiffs and ELVUI_ALM.customDiffs[canonicalID]
    local tag = (custom and custom.tag ~= nil and custom.tag ~= "") and custom.tag or def.tag
    local color = (custom and custom.color ~= nil and custom.color ~= "") and custom.color or def.color
    local lang = ELVUI_ALM.language or "en"
    local cacheKey = tostring(tag) .. "|" .. tostring(color) .. "|" .. tostring(lang)

    local cached = diffConfigCache[canonicalID]
    if cached and cached._key == cacheKey then
        return cached
    end

    local entry = cached or {}
    entry.label = GetDiffLabel(canonicalID)
    entry.tag = tag
    entry.color = color
    entry._key = cacheKey
    diffConfigCache[canonicalID] = entry
    return entry
end

local function SuppressDefaultDifficulty()
    if not ELVUI_ALM.hideBlizzardDiff then return end

    if _G.MinimapCluster and _G.MinimapCluster.InstanceDifficulty then
        local idf = _G.MinimapCluster.InstanceDifficulty
        if idf:GetAlpha() ~= 0 then idf:SetAlpha(0) end
        if idf:IsShown() then idf:Hide() end
        if not idf._almHooked then
            hooksecurefunc(idf, "Show", function(self)
                if ELVUI_ALM.hideBlizzardDiff then
                    self:SetAlpha(0)
                    self:Hide()
                end
            end)
            idf._almHooked = true
        end
    end

    local legacyFrames = {
        _G.MiniMapInstanceDifficulty,
        _G.GuildInstanceDifficulty,
        _G.MiniMapChallengeMode,
    }
    for _, f in ipairs(legacyFrames) do
        if f then
            if f:GetAlpha() ~= 0 then f:SetAlpha(0) end
            if f:IsShown() then f:Hide() end
            if not f._almHooked then
                hooksecurefunc(f, "Show", function(self)
                    if ELVUI_ALM.hideBlizzardDiff then
                        self:SetAlpha(0)
                        self:Hide()
                    end
                end)
                f._almHooked = true
            end
        end
    end

    if _G.ElvUI then
        local E = unpack(_G.ElvUI)
        local MM = E and E:GetModule("Minimap", true)
        if MM and MM.UpdateSettings and not MM._almHooked then
            hooksecurefunc(MM, "UpdateSettings", function()
                if ELVUI_ALM.hideBlizzardDiff and _G.MinimapCluster and _G.MinimapCluster.InstanceDifficulty then
                    _G.MinimapCluster.InstanceDifficulty:Hide()
                end
            end)
            MM._almHooked = true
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

local badge = CreateFrame("Frame", "ALM_BadgeFrame", UIParent)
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
    local lorewalking = IsLorewalkingActive()
    if not inInstance and not lorewalking then
        return nil
    end

    local name, _, difficultyID, difficultyName, maxPlayers, _, _, _, instanceGroupSize = GetInstanceInfo()
    if not lorewalking then
        lorewalking = IsLorewalkingActive(difficultyName)
    end
    local lowerName = type(name) == "string" and name:lower() or ""
    if lowerName ~= "" and lowerName:find("garrison", 1, true) then
        return nil
    end

    local lookupID = lorewalking and 24 or difficultyID
    local canonicalID = ID_ALIASES[lookupID] or lookupID
    if lowerName ~= "" and lowerName:find("torghast", 1, true) then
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

local testState = { active = false, diff = 1 }

local function UpdateTag(forceLayout)
    if forceLayout or not layoutApplied then
        SuppressDefaultDifficulty()
        ApplyStyle()
        layoutApplied = true
    end
    local formattedTag, instName, diffName, diffColor, groupSize = GetCurrentDifficultyInfo()
    if testState.active and IsInInstance() then
        testState.active = false
    end
    if testState.active then
        local cfg = GetDiffConfig(testState.diff)
        local level = testState.diff == 8 and "10" or ""
        formattedTag = ("|cff%s%s%s|r"):format(cfg.color, cfg.tag, level)
        instName, diffName, diffColor, groupSize = L("testName"), cfg.label, cfg.color, 1
    end
    lastInfo.instName = instName
    lastInfo.diffName = diffName
    lastInfo.diffColor = diffColor
    lastInfo.groupSize = groupSize

    if formattedTag then
        SafeSetText(text, formattedTag, ELVUI_ALM.fontSize or 12, ELVUI_ALM.outline or "OUTLINE")
        if not badge:IsShown() then
            badge:Show()
        end
    else
        if badge:IsShown() then
            SafeSetText(text, "", ELVUI_ALM.fontSize or 12, ELVUI_ALM.outline or "OUTLINE")
            badge:Hide()
        end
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
    if not btn or btn._almSkinned or not _G.ElvUI then return end
    local E = unpack(_G.ElvUI)
    local S = E and E:GetModule("Skins", true)
    if S and S.HandleButton then
        S:HandleButton(btn)
        btn._almSkinned = true
    end
end

local vehicleExitTimerPending = false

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

local function ReapplyVehicleExitButtonSkin()
    local button = _G.MainMenuBarVehicleLeaveButton
    if not button or not button:IsShown() then return end
    if button._almVehicleExitSkinned and button.backdrop and button.backdrop:IsShown() then
        return
    end
    ApplyVehicleExitButtonSkin()
    if not vehicleExitTimerPending and not button._almVehicleExitSkinned and C_Timer and C_Timer.After then
        vehicleExitTimerPending = true
        C_Timer.After(0.15, function()
            vehicleExitTimerPending = false
            ApplyVehicleExitButtonSkin()
        end)
    end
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

local RARE_SCANNER_RETRY_DELAYS = { 0, 0.1, 0.5, 1.5, 3, 6, 10 }
local rareScannerSkinScheduled = false

local function GetRareScannerDisplay()
    return _G.RARESCANNER_BUTTON
end

local function IsRareScannerAvailable()
    if C_AddOns and C_AddOns.IsAddOnLoaded then
        return C_AddOns.IsAddOnLoaded("RareScanner") == true
    end
    if IsAddOnLoaded then
        return IsAddOnLoaded("RareScanner") == true
    end
    return _G.RARESCANNER_BUTTON ~= nil
end

local function ApplyRareScannerDisplaySkin()
    EnsureDB()
    if not ELVUI_ALM.skinRareScannerButton then return true end
    if not IsRareScannerAvailable() then return false end
    if not _G.ElvUI then return false end

    local scannerButton = GetRareScannerDisplay()
    if not scannerButton or not scannerButton.ModelView then return false end
    if scannerButton._almRareScannerSkinned then return true end

    local E = unpack(_G.ElvUI)
    local S = E and E:GetModule("Skins", true)
    if not S then return false end

    if scannerButton.SetScript then
        pcall(scannerButton.SetScript, scannerButton, "OnEnter", nil)
        pcall(scannerButton.SetScript, scannerButton, "OnLeave", nil)
    end

    if S.Proxy then
        pcall(S.Proxy, S, "HandleButton", scannerButton)
    elseif S.HandleButton then
        pcall(S.HandleButton, S, scannerButton)
    end

    if scannerButton.CloseButton then
        if S.Proxy then
            pcall(S.Proxy, S, "HandleCloseButton", scannerButton.CloseButton)
        elseif S.HandleCloseButton then
            pcall(S.HandleCloseButton, S, scannerButton.CloseButton)
        elseif S.HandleButton then
            pcall(S.HandleButton, S, scannerButton.CloseButton)
        end

        pcall(function()
            scannerButton.CloseButton:ClearAllPoints()
            scannerButton.CloseButton:SetSize(20, 20)
            scannerButton.CloseButton:SetPoint("TOPRIGHT", scannerButton, "TOPRIGHT", -3, -3)
        end)
    end

    for _, buttonName in ipairs({ "FilterEntityButton", "UnFilterEntityButton" }) do
        local childButton = scannerButton[buttonName]
        if childButton then
            if S.Proxy then
                pcall(S.Proxy, S, "HandleButton", childButton)
            elseif S.HandleButton then
                pcall(S.HandleButton, S, childButton)
            end
            pcall(function()
                childButton:ClearAllPoints()
                childButton:SetSize(16, 16)
                childButton:SetPoint("TOPLEFT", scannerButton, "TOPLEFT", 5, -5)
            end)
        end
    end

    if scannerButton.Title then
        pcall(ApplyWoWFont, scannerButton.Title, 12, "OUTLINE")
    end
    if scannerButton.Description_text then
        pcall(ApplyWoWFont, scannerButton.Description_text, 12, "OUTLINE")
    end

    if scannerButton.SetTemplate then
        pcall(scannerButton.SetTemplate, scannerButton, "Transparent")
    end
    if S.CreateShadow then
        pcall(S.CreateShadow, S, scannerButton)
    elseif E.CreateShadow then
        pcall(E.CreateShadow, E, scannerButton)
    end

    if scannerButton.Center and scannerButton.Center.Show then
        pcall(scannerButton.Center.Show, scannerButton.Center)
    end

    if scannerButton.GetRegions then
        for _, region in ipairs({ scannerButton:GetRegions() }) do
            if region and region.GetObjectType and region:GetObjectType() == "Texture"
                and region.GetTexture and region:GetTexture() == 235408 then
                pcall(region.SetTexture, region, nil)
            end
        end
    end

    scannerButton._almRareScannerSkinned = true
    return true
end

local function ScheduleRareScannerDisplaySkin()
    if rareScannerSkinScheduled then return end
    rareScannerSkinScheduled = true

    local attempt = 1
    local function TrySkin()
        if ApplyRareScannerDisplaySkin() or attempt >= #RARE_SCANNER_RETRY_DELAYS then
            rareScannerSkinScheduled = false
            return
        end

        attempt = attempt + 1
        C_Timer.After(RARE_SCANNER_RETRY_DELAYS[attempt], TrySkin)
    end

    C_Timer.After(RARE_SCANNER_RETRY_DELAYS[attempt], TrySkin)
end

local function HookRareScannerDisplaySkin()
    ScheduleRareScannerDisplaySkin()
    local scannerButton = GetRareScannerDisplay()
    if scannerButton and not scannerButton._almRareScannerShowHooked and scannerButton.HookScript then
        scannerButton._almRareScannerShowHooked = true
        pcall(scannerButton.HookScript, scannerButton, "OnShow", ScheduleRareScannerDisplaySkin)
    end
end

local attScanDone = false
local attSeenFrames = setmetatable({}, { __mode = "k" })

local function GetElvUISkins()
    if not _G.ElvUI then return nil, nil end
    local E = unpack(_G.ElvUI)
    return E, E and E:GetModule("Skins", true)
end

local function IsAllTheThingsAvailable()
    if C_AddOns and C_AddOns.IsAddOnLoaded then
        return C_AddOns.IsAddOnLoaded("AllTheThings") == true
    end
    if IsAddOnLoaded then
        return IsAddOnLoaded("AllTheThings") == true
    end
    return _G.AllTheThings ~= nil
end

local function IsValidATTFrame(obj)
    if type(obj) ~= "table" then return false end
    if type(obj.GetObjectType) ~= "function" or type(obj.SetPoint) ~= "function" then
        return false
    end
    if obj.IsForbidden and obj:IsForbidden() then
        return false
    end
    return true
end

local function FindATTCloseButtonInTree(frame, depth)
    if not IsValidATTFrame(frame) or depth > 3 then return nil end

    local candidates = {
        frame.CloseButton,
        frame.closeButton,
        frame.Close,
        frame.close,
        frame.CloseBtn,
        frame.closeBtn,
        frame.Header and frame.Header.CloseButton,
        frame.Header and frame.Header.closeButton,
        frame.Header and frame.Header.Close,
        frame.TitleBar and frame.TitleBar.CloseButton,
        frame.TitleBar and frame.TitleBar.closeButton,
        frame.TitleFrame and frame.TitleFrame.CloseButton,
    }
    for _, c in ipairs(candidates) do
        if IsValidATTFrame(c) then
            return c
        end
    end

    if frame.GetName then
        local fname = frame:GetName()
        if fname and fname ~= "" then
            for _, suffix in ipairs({ "CloseButton", "closeButton", "Close", "CloseBtn" }) do
                local named = _G[fname .. suffix]
                if IsValidATTFrame(named) then
                    return named
                end
            end
        end
    end

    if frame.GetChildren and frame.GetWidth and frame.GetHeight then
        local fw = frame:GetWidth() or 0
        local fh = frame:GetHeight() or 0
        if fw > 36 and fh > 36 then
            for i = 1, select("#", frame:GetChildren()) do
                local child = select(i, frame:GetChildren())
                if IsValidATTFrame(child) and child.GetObjectType then
                    local otype = child:GetObjectType()
                    if otype == "Button" then
                        local cw = child:GetWidth() or 0
                        local ch = child:GetHeight() or 0
                        local point, _, _, cx, cy = child:GetPoint(1)
                        local isTopRight = (type(point) == "string" and point:find("RIGHT", 1, true) ~= nil)
                            or (cx and cx > 0)
                            or (cy and cy > -28)
                        if cw > 0 and cw <= 34 and ch > 0 and ch <= 34 and isTopRight then
                            return child
                        end
                    elseif otype == "Frame" then
                        local nested = FindATTCloseButtonInTree(child, depth + 1)
                        if nested then
                            return nested
                        end
                    end
                end
            end
        end
    end

    return nil
end

local function FindATTCloseButton(win)
    if not win then return nil end
    return FindATTCloseButtonInTree(win, 0)
end

local function FindATTScrollBarInTree(frame, depth)
    if not IsValidATTFrame(frame) or depth > 3 then return nil end

    local candidates = {
        frame.ScrollBar,
        frame.scrollBar,
        frame.Slider,
        frame.slider,
        frame.ScrollFrame and frame.ScrollFrame.ScrollBar,
        frame.ScrollFrame and frame.ScrollFrame.scrollBar,
        frame.ScrollFrame and frame.ScrollFrame.Slider,
    }
    for _, sb in ipairs(candidates) do
        if IsValidATTFrame(sb) then
            return sb
        end
    end

    if frame.GetChildren then
        for i = 1, select("#", frame:GetChildren()) do
            local child = select(i, frame:GetChildren())
            if IsValidATTFrame(child) and child.GetObjectType then
                local otype = child:GetObjectType()
                if otype == "Slider" then
                    return child
                elseif otype == "Frame" or otype == "ScrollFrame" then
                    local nested = FindATTScrollBarInTree(child, depth + 1)
                    if nested then
                        return nested
                    end
                end
            end
        end
    end

    return nil
end

local function FindATTScrollBar(win)
    if not win then return nil end
    return FindATTScrollBarInTree(win, 0)
end

local function HideButtonOwnTextures(btn)
    if not btn or not btn.GetRegions then return end
    for i = 1, select("#", btn:GetRegions()) do
        local r = select(i, btn:GetRegions())
        if r and r.GetObjectType and r:GetObjectType() == "Texture" and not r._almElvUIStyled then
            pcall(r.SetAlpha, r, 0)
            pcall(r.Hide, r)
        end
    end
end

local function UnpackColorTable(tbl, dr, dg, db, da)
    if type(tbl) ~= "table" then
        return dr, dg, db, da
    end
    local r = tbl[1] ~= nil and tbl[1] or tbl.r
    local g = tbl[2] ~= nil and tbl[2] or tbl.g
    local b = tbl[3] ~= nil and tbl[3] or tbl.b
    local a = tbl[4] ~= nil and tbl[4] or tbl.a
    return r or dr, g or dg, b or db, a or da
end

local function GetElvUIControlColors(E)
    local br, bgc, bb, ba = 0.06, 0.06, 0.06, 0.90
    local er, eg, eb, ea = 0.15, 0.15, 0.15, 1.0
    if E then
        if E.media then
            br, bgc, bb, ba = UnpackColorTable(E.media.backdropcolor, br, bgc, bb, ba)
            er, eg, eb, ea = UnpackColorTable(E.media.bordercolor, er, eg, eb, ea)
        end
        if E.db and E.db.general then
            br, bgc, bb, ba = UnpackColorTable(E.db.general.backdropcolor, br, bgc, bb, ba)
            er, eg, eb, ea = UnpackColorTable(E.db.general.bordercolor, er, eg, eb, ea)
        end
    end
    return br, bgc, bb, ba, er, eg, eb, ea
end

local function ApplyElvUIXTexturesToButton(btn, E, S)
    if not btn then return end
    HideButtonOwnTextures(btn)
    if btn.SetNormalTexture then pcall(btn.SetNormalTexture, btn, "") end
    if btn.SetPushedTexture then pcall(btn.SetPushedTexture, btn, "") end
    if btn.SetDisabledTexture then pcall(btn.SetDisabledTexture, btn, "") end
    if btn.SetHighlightTexture then pcall(btn.SetHighlightTexture, btn, "") end

    if btn.Show then pcall(btn.Show, btn) end
    if btn.SetAlpha then pcall(btn.SetAlpha, btn, 1) end

    local parentFrame = btn.GetParent and btn:GetParent()
    if parentFrame and parentFrame.GetFrameLevel and btn.SetFrameLevel then
        pcall(btn.SetFrameLevel, btn, (parentFrame:GetFrameLevel() or 1) + 30)
    end

    if btn._almXBg then
        pcall(btn._almXBg.SetColorTexture, btn._almXBg, 0, 0, 0, 0)
        pcall(btn._almXBg.SetAlpha, btn._almXBg, 0)
        pcall(btn._almXBg.Hide, btn._almXBg)
    end

    for _, btex in ipairs({ btn._almXBorderTop, btn._almXBorderBot, btn._almXBorderLeft, btn._almXBorderRight }) do
        if btex then
            pcall(btex.SetAlpha, btex, 0)
            pcall(btex.Hide, btex)
        end
    end

    if btn.CreateTexture and not btn._almXBar1 then
        local b1 = btn:CreateTexture(nil, "OVERLAY")
        b1._almElvUIStyled = true
        if b1.SetDrawLayer then pcall(b1.SetDrawLayer, b1, "OVERLAY", 7) end
        b1:SetSize(12, 2.2)
        b1:SetPoint("CENTER", btn, "CENTER", 0, 0)
        b1:SetColorTexture(1, 1, 1, 1)
        if b1.SetRotation then pcall(b1.SetRotation, b1, math.pi * 0.25) end
        btn._almXBar1 = b1

        local b2 = btn:CreateTexture(nil, "OVERLAY")
        b2._almElvUIStyled = true
        if b2.SetDrawLayer then pcall(b2.SetDrawLayer, b2, "OVERLAY", 7) end
        b2:SetSize(12, 2.2)
        b2:SetPoint("CENTER", btn, "CENTER", 0, 0)
        b2:SetColorTexture(1, 1, 1, 1)
        if b2.SetRotation then pcall(b2.SetRotation, b2, -math.pi * 0.25) end
        btn._almXBar2 = b2
    elseif btn._almXBar1 and btn._almXBar2 then
        pcall(btn._almXBar1.SetColorTexture, btn._almXBar1, 1, 1, 1, 1)
        pcall(btn._almXBar1.Show, btn._almXBar1)
        pcall(btn._almXBar2.SetColorTexture, btn._almXBar2, 1, 1, 1, 1)
        pcall(btn._almXBar2.Show, btn._almXBar2)
    end

    if not btn._almXHoverHooked and btn.HookScript then
        btn._almXHoverHooked = true
        pcall(btn.HookScript, btn, "OnEnter", function(self)
            if self._almXBar1 then pcall(self._almXBar1.SetColorTexture, self._almXBar1, 0, 0.702, 1, 1) end
            if self._almXBar2 then pcall(self._almXBar2.SetColorTexture, self._almXBar2, 0, 0.702, 1, 1) end
        end)
        pcall(btn.HookScript, btn, "OnLeave", function(self)
            if self._almXBar1 then pcall(self._almXBar1.SetColorTexture, self._almXBar1, 1, 1, 1, 1) end
            if self._almXBar2 then pcall(self._almXBar2.SetColorTexture, self._almXBar2, 1, 1, 1, 1) end
        end)
    end
end

local function EnsureATTTopRightCloseX(win, E, S)
    if not IsValidATTFrame(win) then return nil end
    local btn = FindATTCloseButton(win)
    if not btn then
        if not win._almTopCloseBtn then
            local b = CreateFrame("Button", nil, win)
            b:SetSize(18, 18)
            b:SetPoint("TOPRIGHT", win, "TOPRIGHT", -3, -3)
            b:SetFrameLevel((win:GetFrameLevel() or 1) + 30)
            b:EnableMouse(true)
            b:SetScript("OnClick", function()
                if win.Hide then pcall(win.Hide, win) end
            end)
            win._almTopCloseBtn = b
        else
            pcall(win._almTopCloseBtn.ClearAllPoints, win._almTopCloseBtn)
            pcall(win._almTopCloseBtn.SetPoint, win._almTopCloseBtn, "TOPRIGHT", win, "TOPRIGHT", -3, -3)
            pcall(win._almTopCloseBtn.SetFrameLevel, win._almTopCloseBtn, (win:GetFrameLevel() or 1) + 30)
        end
        btn = win._almTopCloseBtn
    end
    ApplyElvUIXTexturesToButton(btn, E, S)
    return btn
end

local function StyleATTCloseButtonElvUI(win, E, S)
    local btn = EnsureATTTopRightCloseX(win, E, S)
    if not btn then return end

    if not btn._almXShowHooked and btn.HookScript then
        btn._almXShowHooked = true
        pcall(btn.HookScript, btn, "OnShow", function(self)
            if not ELVUI_ALM or not ELVUI_ALM.skinAllTheThings then return end
            local curE, curS = GetElvUISkins()
            if curE and curS then
                ApplyElvUIXTexturesToButton(self, curE, curS)
            end
        end)
    end
    btn._almCloseElvUISkinned = true
end

local function StyleATTScrollBarElvUI(win, S)
    if not win or not S or not S.HandleScrollBar then return end
    local sb = FindATTScrollBar(win)
    if not IsValidATTFrame(sb) or sb._almElvScrollSkinned then return end
    sb._almElvScrollSkinned = true
    pcall(S.HandleScrollBar, S, sb)
end

local function HideBottomRightCornerTextures(frame, depth)
    if not IsValidATTFrame(frame) or depth > 3 then return end
    if frame.GetRegions and frame.GetWidth and frame.GetHeight then
        local fw = frame:GetWidth() or 0
        local fh = frame:GetHeight() or 0
        for i = 1, select("#", frame:GetRegions()) do
            local r = select(i, frame:GetRegions())
            if r and r.GetObjectType and r:GetObjectType() == "Texture" and not r._almElvSizerTex then
                local rw = r.GetWidth and (r:GetWidth() or 0) or 0
                local rh = r.GetHeight and (r:GetHeight() or 0) or 0
                local point, _, _, cx, cy = r.GetPoint and r:GetPoint(1)
                local nearBottomRight = (type(point) == "string" and point:find("BOTTOMRIGHT", 1, true) ~= nil)
                    or (cx and cy and fw > 40 and fh > 40 and cx > (fw * 0.65) and cy < -(fh * 0.65))
                if nearBottomRight and rw <= 32 and rh <= 32 then
                    pcall(r.SetAlpha, r, 0)
                    pcall(r.Hide, r)
                end
            end
        end
    end
    if frame.GetChildren then
        for i = 1, select("#", frame:GetChildren()) do
            local child = select(i, frame:GetChildren())
            if IsValidATTFrame(child) and child.GetObjectType and child:GetObjectType() == "Frame" then
                HideBottomRightCornerTextures(child, depth + 1)
            end
        end
    end
end

local function ApplyElvUIStyleToResizeHandle(handle, E, S)
    if not handle or not IsValidATTFrame(handle) then return end

    if handle.GetRegions then
        for i = 1, select("#", handle:GetRegions()) do
            local r = select(i, handle:GetRegions())
            if r and r.GetObjectType and r:GetObjectType() == "Texture" and not r._almElvSizerTex then
                pcall(r.SetAlpha, r, 0)
                pcall(r.Hide, r)
            end
        end
    end

    if handle.SetNormalTexture then pcall(handle.SetNormalTexture, handle, "") end
    if handle.SetPushedTexture then pcall(handle.SetPushedTexture, handle, "") end
    if handle.SetDisabledTexture then pcall(handle.SetDisabledTexture, handle, "") end
    if handle.SetHighlightTexture then pcall(handle.SetHighlightTexture, handle, "") end

    if handle.Show then pcall(handle.Show, handle) end
    if handle.SetAlpha then pcall(handle.SetAlpha, handle, 1) end

    local parentFrame = handle.GetParent and handle:GetParent()
    if parentFrame and parentFrame.GetFrameLevel and handle.SetFrameLevel then
        pcall(handle.SetFrameLevel, handle, (parentFrame:GetFrameLevel() or 1) + 35)
    end

    if handle._almElvSizerBg then
        pcall(handle._almElvSizerBg.SetColorTexture, handle._almElvSizerBg, 0, 0, 0, 0)
        pcall(handle._almElvSizerBg.SetAlpha, handle._almElvSizerBg, 0)
        pcall(handle._almElvSizerBg.Hide, handle._almElvSizerBg)
    end

    for _, btex in ipairs({ handle._almSizerBorderTop, handle._almSizerBorderBot, handle._almSizerBorderLeft, handle._almSizerBorderRight }) do
        if btex then
            pcall(btex.SetAlpha, btex, 0)
            pcall(btex.Hide, btex)
        end
    end

    if handle.CreateTexture and not handle._almSizerBar1 then
        local b1 = handle:CreateTexture(nil, "OVERLAY")
        b1._almElvSizerTex = true
        if b1.SetDrawLayer then pcall(b1.SetDrawLayer, b1, "OVERLAY", 7) end
        b1:SetSize(9, 2)
        b1:SetPoint("BOTTOMRIGHT", handle, "BOTTOMRIGHT", -3, 3)
        b1:SetColorTexture(1, 1, 1, 1)
        handle._almSizerBar1 = b1

        local b2 = handle:CreateTexture(nil, "OVERLAY")
        b2._almElvSizerTex = true
        if b2.SetDrawLayer then pcall(b2.SetDrawLayer, b2, "OVERLAY", 7) end
        b2:SetSize(6, 2)
        b2:SetPoint("BOTTOMRIGHT", handle, "BOTTOMRIGHT", -3, 7)
        b2:SetColorTexture(1, 1, 1, 1)
        handle._almSizerBar2 = b2

        local b3 = handle:CreateTexture(nil, "OVERLAY")
        b3._almElvSizerTex = true
        if b3.SetDrawLayer then pcall(b3.SetDrawLayer, b3, "OVERLAY", 7) end
        b3:SetSize(3, 2)
        b3:SetPoint("BOTTOMRIGHT", handle, "BOTTOMRIGHT", -3, 11)
        b3:SetColorTexture(1, 1, 1, 1)
        handle._almSizerBar3 = b3
    elseif handle._almSizerBar1 and handle._almSizerBar2 then
        pcall(handle._almSizerBar1.Show, handle._almSizerBar1)
        pcall(handle._almSizerBar1.SetAlpha, handle._almSizerBar1, 1)
        pcall(handle._almSizerBar2.Show, handle._almSizerBar2)
        pcall(handle._almSizerBar2.SetAlpha, handle._almSizerBar2, 1)
        if handle._almSizerBar3 then
            pcall(handle._almSizerBar3.Show, handle._almSizerBar3)
            pcall(handle._almSizerBar3.SetAlpha, handle._almSizerBar3, 1)
        end
    end

    if not handle._almSizerHoverHooked and handle.HookScript then
        handle._almSizerHoverHooked = true
        pcall(handle.HookScript, handle, "OnEnter", function(self)
            if self._almSizerBar1 then pcall(self._almSizerBar1.SetColorTexture, self._almSizerBar1, 0, 0.702, 1, 1) end
            if self._almSizerBar2 then pcall(self._almSizerBar2.SetColorTexture, self._almSizerBar2, 0, 0.702, 1, 1) end
            if self._almSizerBar3 then pcall(self._almSizerBar3.SetColorTexture, self._almSizerBar3, 0, 0.702, 1, 1) end
        end)
        pcall(handle.HookScript, handle, "OnLeave", function(self)
            if self._almSizerBar1 then pcall(self._almSizerBar1.SetColorTexture, self._almSizerBar1, 1, 1, 1, 1) end
            if self._almSizerBar2 then pcall(self._almSizerBar2.SetColorTexture, self._almSizerBar2, 1, 1, 1, 1) end
            if self._almSizerBar3 then pcall(self._almSizerBar3.SetColorTexture, self._almSizerBar3, 1, 1, 1, 1) end
        end)
    end

    if not handle._almSizerShowHooked and handle.HookScript then
        handle._almSizerShowHooked = true
        pcall(handle.HookScript, handle, "OnShow", function(self)
            if not ELVUI_ALM or not ELVUI_ALM.skinAllTheThings then return end
            local curE, curS = GetElvUISkins()
            if curE then
                ApplyElvUIStyleToResizeHandle(self, curE, curS)
            end
        end)
    end

    handle._almElvSizerSkinned = true
end

local function EnsureATTResizeGrip(win, E, S)
    if not IsValidATTFrame(win) then return nil end
    if win._almResizeGrip then
        pcall(win._almResizeGrip.ClearAllPoints, win._almResizeGrip)
        pcall(win._almResizeGrip.SetPoint, win._almResizeGrip, "BOTTOMRIGHT", win, "BOTTOMRIGHT", -2, 2)
        pcall(win._almResizeGrip.SetFrameLevel, win._almResizeGrip, (win:GetFrameLevel() or 1) + 35)
        return win._almResizeGrip
    end

    local grip = CreateFrame("Button", nil, win)
    grip:SetSize(18, 18)
    grip:SetPoint("BOTTOMRIGHT", win, "BOTTOMRIGHT", -2, 2)
    grip:SetFrameLevel((win:GetFrameLevel() or 1) + 35)
    grip:EnableMouse(true)

    local dragging = false
    local startX, startY, startW, startH, startScale

    grip:SetScript("OnMouseDown", function(self, mouseBtn)
        if mouseBtn ~= "LeftButton" then return end
        dragging = true
        local cx, cy = GetCursorPosition()
        startX, startY = cx or 0, cy or 0
        startW = (win.GetWidth and win:GetWidth()) or 300
        startH = (win.GetHeight and win:GetHeight()) or 300
        startScale = (win.GetEffectiveScale and win:GetEffectiveScale()) or 1
        if startScale <= 0 then startScale = 1 end

        if win.SetResizable then
            pcall(win.SetResizable, win, true)
        end
        if win.StartSizing and (not win.IsResizable or win:IsResizable()) then
            pcall(win.StartSizing, win, "BOTTOMRIGHT")
        end

        self:SetScript("OnUpdate", function()
            if not dragging then return end
            local curX, curY = GetCursorPosition()
            local dx = ((curX or startX) - startX) / startScale
            local dy = (startY - (curY or startY)) / startScale
            local newW = math.max(200, startW + dx)
            local newH = math.max(140, startH + dy)
            if win.SetSize then
                pcall(win.SetSize, win, newW, newH)
            end
        end)
    end)

    grip:SetScript("OnMouseUp", function(self)
        if not dragging then return end
        dragging = false
        self:SetScript("OnUpdate", nil)
        if win.StopMovingOrSizing then
            pcall(win.StopMovingOrSizing, win)
        end
    end)

    win._almResizeGrip = grip
    return grip
end

local function StyleATTResizeHandleElvUI(win, E, S)
    local handle = EnsureATTResizeGrip(win, E, S)
    if handle then
        ApplyElvUIStyleToResizeHandle(handle, E, S)
    end
    HideBottomRightCornerTextures(win, 0)
end

local function StyleSingleATTWindowElvUI(win, E, S)
    if not ELVUI_ALM or not ELVUI_ALM.skinAllTheThings then return end
    if not IsValidATTFrame(win) then return end

    if win._almFullSkinned then
        if win._almTopCloseBtn then
            ApplyElvUIXTexturesToButton(win._almTopCloseBtn, E, S)
        end
        if win._almResizeGrip then
            ApplyElvUIStyleToResizeHandle(win._almResizeGrip, E, S)
        end
        return
    end

    StyleATTCloseButtonElvUI(win, E, S)
    StyleATTScrollBarElvUI(win, S)
    StyleATTResizeHandleElvUI(win, E, S)
    win._almFullSkinned = true

    if not win._almWinShowHooked and win.HookScript then
        win._almWinShowHooked = true
        pcall(win.HookScript, win, "OnShow", function(self)
            if not ELVUI_ALM or not ELVUI_ALM.skinAllTheThings then return end
            local curE, curS = GetElvUISkins()
            if curE and curS then
                StyleATTCloseButtonElvUI(self, curE, curS)
                StyleATTScrollBarElvUI(self, curS)
                StyleATTResizeHandleElvUI(self, curE, curS)
            end
        end)
    end

    attSeenFrames[win] = true
end

local function ExtractWindowFromEntry(entry)
    if IsValidATTFrame(entry) then
        return entry
    end
    if type(entry) == "table" then
        local f = rawget(entry, "frame") or rawget(entry, "window") or rawget(entry, "Window")
        if IsValidATTFrame(f) then
            return f
        end
    end
    return nil
end

local function ScanATTWindowsOnce()
    if not ELVUI_ALM or not ELVUI_ALM.skinAllTheThings then return true end
    if not IsAllTheThingsAvailable() or not _G.AllTheThings then
        return false
    end

    local E, S = GetElvUISkins()
    if not E or not S then
        return false
    end

    local att = _G.AllTheThings
    local cols = {
        att.Windows,
        att.windows,
        att.OpenWindows,
        att.openWindows,
        att.ChildWindows,
        att.childWindows,
    }
    for _, tbl in ipairs(cols) do
        if type(tbl) == "table" then
            for _, entry in pairs(tbl) do
                local win = ExtractWindowFromEntry(entry)
                if win then
                    StyleSingleATTWindowElvUI(win, E, S)
                end
            end
        end
    end
    return true
end

local attWindowHooksInstalled = false

local function HookATTNewWindowCreation()
    if attWindowHooksInstalled or not hooksecurefunc or not _G.AllTheThings then return end
    local att = _G.AllTheThings
    local fnNames = { "CreateWindow", "GetWindow", "OpenWindow", "NewWindow" }
    local hookedAny = false
    for _, fnName in ipairs(fnNames) do
        if type(att[fnName]) == "function" then
            hookedAny = true
            pcall(hooksecurefunc, att, fnName, function(_, arg1, arg2)
                if not ELVUI_ALM or not ELVUI_ALM.skinAllTheThings then return end
                if C_Timer and C_Timer.After then
                    C_Timer.After(0.05, function()
                        ScanATTWindowsOnce()
                        for _, candidate in ipairs({ arg1, arg2 }) do
                            local win = ExtractWindowFromEntry(candidate)
                            if win then
                                local E, S = GetElvUISkins()
                                if E and S then
                                    StyleSingleATTWindowElvUI(win, E, S)
                                end
                            end
                        end
                    end)
                else
                    ScanATTWindowsOnce()
                end
            end)
        end
    end
    if hookedAny then
        attWindowHooksInstalled = true
    end
end

local function HookAllTheThingsSkin()
    if not ELVUI_ALM or not ELVUI_ALM.skinAllTheThings then return end
    HookATTNewWindowCreation()
    if attScanDone then
        ScanATTWindowsOnce()
        return
    end
    if C_Timer and C_Timer.After then
        C_Timer.After(1.0, function()
            HookATTNewWindowCreation()
            if ScanATTWindowsOnce() then
                attScanDone = true
            end
        end)
    else
        if ScanATTWindowsOnce() then
            attScanDone = true
        end
    end
end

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
    local lastEntry = entries[#entries]
    entries[#entries + 1] = { enteredAt = now }
    if lastEntry and lastEntry.enteredAt > now then
        table.sort(entries, function(a, b)
            return a.enteredAt < b.enteredAt
        end)
    end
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

local InstanceTimer = { resumeWindow = 600, types = { party = true, raid = true, scenario = true, pvp = true, arena = true } }

function InstanceTimer.Get()
    EnsureDB()
    if type(ELVUI_ALM.instanceTimers) ~= "table" then ELVUI_ALM.instanceTimers = {} end
    return ELVUI_ALM.instanceTimers[Profiles.CharacterKey()]
end

function InstanceTimer.Format(seconds)
    seconds = math.max(0, seconds)
    local hours = math.floor(seconds / 3600)
    local minutes = math.floor(seconds / 60) % 60
    if hours > 0 then
        return string.format("%d:%02d:%02d", hours, minutes, seconds % 60)
    end
    return string.format("%d:%02d", minutes, seconds % 60)
end

function InstanceTimer.Report(timer)
    local ended = timer.leftAt or GetInstanceEntryTimestamp()
    Profiles.Print(L("chatInstanceTime"):format(("|cff%s%s|r"):format(timer.color or "ffd100", timer.name or "?"), InstanceTimer.Format(ended - timer.startedAt)))
end

function InstanceTimer.Color()
    local _, _, _, color = GetCurrentDifficultyInfo()
    return color
end

function InstanceTimer.Update()
    local timer = InstanceTimer.Get()
    local now = GetInstanceEntryTimestamp()
    local inInstance, instanceType = IsInInstance()
    local name, _, _, _, _, _, _, instanceID = GetInstanceInfo()
    local garrison = type(name) == "string" and name:lower():find("garrison", 1, true)

    if not inInstance or not InstanceTimer.types[instanceType] or garrison then
        if timer then
            InstanceTimer.Report(timer)
            ELVUI_ALM.instanceTimers[Profiles.CharacterKey()] = nil
        end
        return
    end

    local id = tostring(instanceID)
    if timer and timer.id == id and (not timer.leftAt or now - timer.leftAt <= InstanceTimer.resumeWindow) then
        timer.leftAt = nil
        timer.color = InstanceTimer.Color() or timer.color
        return
    end
    if timer then InstanceTimer.Report(timer) end
    ELVUI_ALM.instanceTimers[Profiles.CharacterKey()] = { id = id, name = name, color = InstanceTimer.Color(), startedAt = now }
end

function InstanceTimer.Text()
    if testState.active then return "12:34" end
    local timer = InstanceTimer.Get()
    if not timer or timer.leftAt or not IsInInstance() then return nil end
    return InstanceTimer.Format(GetInstanceEntryTimestamp() - timer.startedAt)
end

InstanceTimer.frame = CreateFrame("Frame")
InstanceTimer.frame:RegisterEvent("PLAYER_ENTERING_WORLD")
InstanceTimer.frame:RegisterEvent("PLAYER_LOGOUT")
InstanceTimer.frame:RegisterEvent("PLAYER_DIFFICULTY_CHANGED")
InstanceTimer.frame:RegisterEvent("CHALLENGE_MODE_START")
InstanceTimer.frame:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_LOGOUT" then
        local timer = InstanceTimer.Get()
        if timer and not timer.leftAt then timer.leftAt = GetInstanceEntryTimestamp() end
        return
    end
    if event ~= "PLAYER_ENTERING_WORLD" then
        local timer = InstanceTimer.Get()
        if timer and IsInInstance() then timer.color = InstanceTimer.Color() or timer.color end
        return
    end
    InstanceTimer.Update()
end)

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
    local timeText = InstanceTimer.Text()
    if timeText then
        GameTooltip:AddDoubleLine(L("tooltipInstanceTime"), timeText, 0.8, 0.8, 0.8, 1, 1, 1)
    end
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
    if issecretvalue and issecretvalue(message) then return false end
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

badge:SetScript("OnEvent", function(_, event, message, isReloadingUi)
    if event == "CHAT_MSG_SYSTEM" then
        if issecretvalue and issecretvalue(message) then return end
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
        local skipTracking = message == true or isReloadingUi == true
        C_Timer.After(0.5, function()
            if ELVUI_ALM.trackInstanceEntries == false then return end
            if not skipTracking then
                TrackInstanceEntry()
            end
            UpdateTag(true)
        end)
        return
    end
    UpdateTag(event == "ZONE_CHANGED_NEW_AREA")
end)

local YARDS_TO_METERS = 0.9144
local YARDS_TO_INCHES = 36

local pinFrame = CreateFrame("Frame", "ALM_MapPinFrame", UIParent)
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
    if not ELVUI_ALM or not ELVUI_ALM.showPinDistance then
        return nil
    end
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
        if not distanceText._almHidden and distanceText.Hide then
            pcall(distanceText.Hide, distanceText)
            distanceText._almHidden = true
        end
        lastDisplayedString = ""
        return false
    end
    distanceText._almHidden = false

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
    if pinTicker >= 0.75 then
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

local function ApplyDeleteButtonFont(btn, popup)
    if not btn then return end
    local fs = btn:GetFontString()
    if not fs then return end

    local popupText = popup and (popup.text or (popup.GetName and _G[popup:GetName() .. "Text"]))
    local fontPath, fontSize
    if popupText and popupText.GetFont then
        fontPath, fontSize = popupText:GetFont()
    end

    if type(fontPath) == "string" and fontPath ~= "" then
        fs:SetFont(fontPath, math.max(12, fontSize or 12), "OUTLINE")
    else
        ApplyWoWFont(fs, 12, "OUTLINE")
    end
end

local function SetDeleteButtonColor(btn, isConfirmed, popup)
    if not btn then return end
    local reqWord = GetRequiredDeleteWord()
    local fs = btn:GetFontString()
    if isConfirmed then
        SafeSetText(fs, "|cff1eff00" .. reqWord .. "|r", 12, "OUTLINE")
    else
        SafeSetText(fs, "|cffff3838" .. reqWord .. "|r", 12, "OUTLINE")
    end
    ApplyDeleteButtonFont(btn, popup)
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
    if popup._almDeleteBtn then
        SetDeleteButtonColor(popup._almDeleteBtn, true, popup)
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

local ALM_DELETE_POPUP_WIDTH = 390
local ALM_STANDARD_POPUP_WIDTH = 320

local function GetPopupParts(popup)
    local name = popup.GetName and popup:GetName()
    return popup.button1 or (name and _G[name .. "Button1"]),
        popup.button2 or (name and _G[name .. "Button2"]),
        popup.text or (name and _G[name .. "Text"]),
        popup.editBox or (name and _G[name .. "EditBox"])
end

local function SavePoints(region)
    local points = {}
    if region and region.GetNumPoints then
        for i = 1, region:GetNumPoints() do
            points[i] = { region:GetPoint(i) }
        end
    end
    return points
end

local function RestorePoints(region, points)
    if not region or not points or #points == 0 then return end
    region:ClearAllPoints()
    for _, point in ipairs(points) do
        region:SetPoint(unpack(point, 1, 5))
    end
end

local function RememberDeleteLayout(popup)
    if popup._almLayout then return end
    local button1, button2, text, editBox = GetPopupParts(popup)
    popup._almLayout = {
        button1 = SavePoints(button1),
        button2 = SavePoints(button2),
        text = SavePoints(text),
        editShown = editBox and editBox:IsShown(),
    }
end

local function RestoreDeletePopup(popup)
    if popup._almDeleteBtn then
        popup._almDeleteBtn:Hide()
    end
    local layout = popup._almLayout
    if not layout then return end
    popup._almLayout = nil

    local button1, button2, text, editBox = GetPopupParts(popup)
    RestorePoints(button1, layout.button1)
    RestorePoints(button2, layout.button2)
    RestorePoints(text, layout.text)
    if editBox and layout.editShown then
        editBox:Show()
    end
    if layout.compacted then
        if popup.maxWidthSoFar then popup.maxWidthSoFar = 0 end
        if popup.maxHeightSoFar then popup.maxHeightSoFar = 0 end
        popup:SetWidth(ALM_STANDARD_POPUP_WIDTH)
    end
end

local function KeepDeletePopupCompact(popup)
    if not popup or not popup.GetWidth or not popup.SetWidth then return end

    local currentWidth = popup:GetWidth()
    if type(currentWidth) ~= "number" or currentWidth <= ALM_DELETE_POPUP_WIDTH then
        return
    end
    if popup._almLayout then
        popup._almLayout.compacted = true
    end
    local previousMax = tonumber(popup.maxWidthSoFar) or 0
    popup.maxWidthSoFar = math.max(previousMax, currentWidth)
    popup:SetWidth(ALM_DELETE_POPUP_WIDTH)

    local text = popup.text or (popup.GetName and _G[popup:GetName() .. "Text"])
    if text and text.SetWordWrap then
        text:SetWordWrap(true)
        local icon = popup.icon or (popup.GetName and _G[popup:GetName() .. "Icon"])
        if icon then
            text:ClearAllPoints()
            text:SetPoint("TOPLEFT", popup, "TOPLEFT", 78, -16)
            text:SetPoint("TOPRIGHT", popup, "TOPRIGHT", -32, -16)
        end
    end
    if type(StaticPopup_Resize) == "function" and popup.which then
        pcall(StaticPopup_Resize, popup, popup.which)
    end
end

local function SetupQuickDelete(popup)
    if not popup then return end

    local editBox = popup.editBox or (popup.GetName and _G[popup:GetName() .. "EditBox"])

    if not ELVUI_ALM.quickDelete or not PopupRequiresTypedWord(popup) then
        RestoreDeletePopup(popup)
        return
    end

    local reqWord = GetRequiredDeleteWord()

    if not popup._almDeleteBtn and editBox then
        local btn = CreateFrame("Button", popup:GetName() .. "_ALMQuickDeleteBtn", popup, "UIPanelButtonTemplate")
        btn:SetSize(130, 22)
        SkinButtonElvUI(btn)

        btn:SetScript("OnClick", function()
            FillDeleteBox(popup)
        end)
        btn:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            SkinTooltipElvUI(GameTooltip)
            GameTooltip:AddLine(L("deleteTooltipTitle"), 1, 0.82, 0)
            GameTooltip:AddLine(L("deleteTooltipDesc"):format(reqWord), 0.9, 0.9, 0.9, true)
            GameTooltip:Show()
        end)
        btn:SetScript("OnLeave", function()
            GameTooltip:Hide()
        end)
        popup._almDeleteBtn = btn
        popup:HookScript("OnHide", function(self)
            if not self:IsShown() then
                RestoreDeletePopup(self)
            end
        end)
    end

    if popup._almDeleteBtn then
        SkinButtonElvUI(popup._almDeleteBtn)
        ApplyDeleteButtonFont(popup._almDeleteBtn, popup)
        local currentTxt = strtrim((editBox and editBox:GetText()) or "")
        local alreadyTyped = (strupper(currentTxt) == strupper(reqWord))
        SetDeleteButtonColor(popup._almDeleteBtn, alreadyTyped, popup)
        popup._almDeleteBtn:Show()
        RememberDeleteLayout(popup)
        PositionDeleteLayout(popup, popup._almDeleteBtn, editBox)
        KeepDeletePopupCompact(popup)
    end
end

local function RefreshAllPopups()
    if not StaticPopup_ForEachShownDialog then return end
    StaticPopup_ForEachShownDialog(function(popup)
        SetupQuickDelete(popup)
    end)
end

if hooksecurefunc and _G.StaticPopup_Show then
    hooksecurefunc("StaticPopup_Show", function(which)
        if not ELVUI_ALM or not ELVUI_ALM.quickDelete then return end
        if which ~= "DELETE_GOOD_ITEM" and which ~= "DELETE_QUEST_ITEM" and which ~= "DELETE_GOOD_QUEST_ITEM" then
            return
        end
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

local function StripTitleFromActiveTooltip(titleText)
    local E = _G.ElvUI and unpack(_G.ElvUI)
    local ACD_Elv = _G.LibStub and _G.LibStub("AceConfigDialog-3.0-ElvUI", true)
    local ACD = _G.LibStub and _G.LibStub("AceConfigDialog-3.0", true)
    local targets = {
        _G.ElvUIConfigTooltip,
        ACD_Elv and ACD_Elv.tooltip,
        ACD and ACD.tooltip,
        E and E.Libs and E.Libs.AceConfigDialog and E.Libs.AceConfigDialog.tooltip,
        E and E.ConfigTooltip,
        _G.GameTooltip,
    }
    local seen = {}
    for _, tt in pairs(targets) do
        if tt and not seen[tt] then
            seen[tt] = true
            local ttName = tt.GetName and tt:GetName()
            local left1 = ttName and _G[ttName .. "TextLeft1"] or nil
            if left1 and left1.GetText and left1:GetText() == titleText then
                local numLines = tt.NumLines and tt:NumLines() or 0
                if numLines > 1 then
                    local kept = {}
                    for i = 2, numLines do
                        local l = _G[ttName .. "TextLeft" .. i]
                        local r = _G[ttName .. "TextRight" .. i]
                        local lt = l and l:GetText()
                        local rt = r and r:GetText()
                        if lt and lt ~= "" then
                            local lr, lg, lb = l:GetTextColor()
                            kept[#kept + 1] = {
                                left = lt,
                                lr = lr or 1, lg = lg or 1, lb = lb or 1,
                                right = (rt and rt ~= "") and rt or nil,
                            }
                        end
                    end
                    if #kept > 0 then
                        tt:ClearLines()
                        for _, row in ipairs(kept) do
                            if row.right then
                                tt:AddDoubleLine(row.left, row.right, row.lr, row.lg, row.lb, 1, 1, 1)
                            else
                                tt:AddLine(row.left, row.lr, row.lg, row.lb, true)
                            end
                        end
                        tt:Show()
                    end
                end
            end
        end
    end
end

local hookedTooltips = {}
local cachedRSFullName = nil
local cachedRSBaseName = nil
local cachedATTFullName = nil
local cachedATTBaseName = nil

local function RefreshRareScannerTitleCache()
    local lang = (ELVUI_ALM and ELVUI_ALM.language) or "en"
    local t = LOCALES[lang] or LOCALES.en
    local baseRS = t.skinRareScannerButton or LOCALES.en.skinRareScannerButton
    cachedRSBaseName = baseRS
    cachedRSFullName = baseRS .. " |cff00b3ff[?]|r"
    local baseATT = t.skinAllTheThings or LOCALES.en.skinAllTheThings
    cachedATTBaseName = baseATT
    cachedATTFullName = baseATT .. " |cff00b3ff[?]|r"
end

local function HookTooltipSuppressTitle(tt)
    if not tt or hookedTooltips[tt] or type(tt.SetText) ~= "function" then return end
    hookedTooltips[tt] = true
    if not cachedRSBaseName then
        RefreshRareScannerTitleCache()
    end
    local origSetText = tt.SetText
    tt.SetText = function(self, txt, ...)
        if txt and (txt == cachedRSFullName or txt == cachedRSBaseName or txt == cachedATTFullName or txt == cachedATTBaseName) then
            return
        end
        return origSetText(self, txt, ...)
    end
end

local function InstallRareScannerTooltipHooks()
    RefreshRareScannerTitleCache()
    local E = _G.ElvUI and unpack(_G.ElvUI)
    local ACD_Elv = _G.LibStub and _G.LibStub("AceConfigDialog-3.0-ElvUI", true)
    local ACD = _G.LibStub and _G.LibStub("AceConfigDialog-3.0", true)
    local targets = {
        _G.ElvUIConfigTooltip,
        ACD_Elv and ACD_Elv.tooltip,
        ACD and ACD.tooltip,
        E and E.Libs and E.Libs.AceConfigDialog and E.Libs.AceConfigDialog.tooltip,
        E and E.ConfigTooltip,
        _G.GameTooltip,
    }
    for _, tt in pairs(targets) do
        HookTooltipSuppressTitle(tt)
    end
end

local function PromptReloadForSkins()
    local isPL = (ELVUI_ALM and ELVUI_ALM.language == "pl")
    local reloadText = isPL
        and "Zmiana stylu wymaga przeładowania interfejsu (/reload). Przeładować teraz?"
        or "Changing a skin requires reloading the UI (/reload). Reload now?"
    local yesLabel = isPL and "Przeładuj" or "Reload"
    local noLabel = isPL and "Później" or "Later"

    if StaticPopupDialogs then
        local dialog = StaticPopupDialogs["ELVUI_ALM_RELOAD_UI"]
        if not dialog then
            dialog = {
                OnAccept = function()
                    if ReloadUI then
                        ReloadUI()
                    end
                end,
                timeout = 0,
                whileDead = 1,
                hideOnEscape = 1,
                preferredIndex = 3,
            }
            StaticPopupDialogs["ELVUI_ALM_RELOAD_UI"] = dialog
        end
        dialog.text = reloadText
        dialog.button1 = yesLabel
        dialog.button2 = noLabel

        if StaticPopup_Show then
            StaticPopup_Show("ELVUI_ALM_RELOAD_UI")
            return
        end
    end

    if ReloadUI then
        ReloadUI()
    end
end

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
        testSpacer = {
            order = 5.05,
            type = "description",
            width = "full",
            name = "\n",
        },
        testDifficulty = {
            order = 5.1,
            type = "select",
            name = L("testDifficulty"),
            values = function()
                local values = {}
                for _, diffID in ipairs(DIFF_ORDER) do
                    values[diffID] = GetDiffLabel(diffID)
                end
                return values
            end,
            sorting = DIFF_ORDER,
            get = function() return testState.diff end,
            set = function(_, val)
                testState.diff = val
                UpdateTag()
            end,
        },
        testButton = {
            order = 5.2,
            type = "execute",
            name = L("testButton"),
            func = function()
                testState.active = not testState.active
                UpdateTag(true)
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
                            PromptReloadForSkins()
                        end,
                    },
                    skinRareScannerButton = {
                        order = 2,
                        type = "toggle",
                        width = "full",
                        name = L("skinRareScannerButton") .. " |cff00b3ff[?]|r",
                        desc = function()
                            InstallRareScannerTooltipHooks()
                            local titleText = L("skinRareScannerButton") .. " |cff00b3ff[?]|r"
                            StripTitleFromActiveTooltip(titleText)
                            return L("requiresRareScanner")
                        end,
                        get = function() EnsureDB(); return ELVUI_ALM.skinRareScannerButton == true end,
                        set = function(_, val)
                            EnsureDB()
                            ELVUI_ALM.skinRareScannerButton = not not val
                            PromptReloadForSkins()
                        end,
                    },
                    skinAllTheThings = {
                        order = 3,
                        type = "toggle",
                        width = "full",
                        name = L("skinAllTheThings") .. " |cff00b3ff[?]|r",
                        desc = function()
                            InstallRareScannerTooltipHooks()
                            local titleText = L("skinAllTheThings") .. " |cff00b3ff[?]|r"
                            StripTitleFromActiveTooltip(titleText)
                            return L("requiresAllTheThings")
                        end,
                        get = function() EnsureDB(); return ELVUI_ALM.skinAllTheThings ~= false end,
                        set = function(_, val)
                            EnsureDB()
                            ELVUI_ALM.skinAllTheThings = not not val
                            PromptReloadForSkins()
                        end,
                    },
                },
            },
            profiles = {
                order = 6,
                type = "group",
                name = L("tabProfiles"),
                args = {
                    profileDesc = {
                        order = 1,
                        type = "description",
                        width = "full",
                        name = L("profileDesc") .. "\n\n",
                    },
                    profileCurrent = {
                        order = 2,
                        type = "select",
                        name = L("profileCurrent"),
                        values = function() return Profiles.List() end,
                        get = function() EnsureDB(); return ELVUI_ALM.activeProfile end,
                        set = function(_, val) Profiles.Switch(val) end,
                    },
                    profileNew = {
                        order = 3,
                        type = "input",
                        name = L("profileNew"),
                        get = function() return "" end,
                        set = function(_, val) Profiles.Create(val) end,
                    },
                    profileCopy = {
                        order = 4,
                        type = "select",
                        name = L("profileCopy"),
                        values = function() return Profiles.List(ELVUI_ALM.activeProfile) end,
                        get = function() return nil end,
                        set = function(_, val) Profiles.CopyFrom(val) end,
                        confirm = function() return L("profileCopyConfirm") end,
                    },
                    profileDelete = {
                        order = 5,
                        type = "select",
                        name = L("profileDelete"),
                        values = function() return Profiles.List(ELVUI_ALM.activeProfile, Profiles.defaultName) end,
                        get = function() return nil end,
                        set = function(_, val) Profiles.Delete(val) end,
                        confirm = function() return L("profileDeleteConfirm") end,
                    },
                    profileExport = {
                        order = 6,
                        type = "input",
                        multiline = 5,
                        width = "full",
                        name = L("profileExport"),
                        get = function() return Profiles.Export() end,
                        set = function() end,
                    },
                    profileImport = {
                        order = 7,
                        type = "input",
                        multiline = 5,
                        width = "full",
                        name = L("profileImport"),
                        get = function() return "" end,
                        set = function(_, val) Profiles.Import(val) end,
                    },
                },
            },
            language = {
                order = 5,
                type = "group",
                name = L("tabLanguage"),
                args = {
                    languageHeader = {
                        order = 1,
                        type = "header",
                        name = L("languageHeader"),
                    },
                    spacerAfterLanguageHeader = {
                        order = 2,
                        type = "description",
                        width = "full",
                        name = "\n\n",
                    },
                    language = {
                        order = 3,
                        type = "select",
                        name = "",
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
                            SyncActiveLocale()
                            RefreshRareScannerTitleCache()
                            lastDisplayedString = ""
                            UpdateTag()
                            RefreshPinDistance()
                            Profiles.RebuildOptions()
                        end,
                    },
                    spacerAfterLanguage = {
                        order = 4,
                        type = "description",
                        width = "full",
                        name = "\n\n",
                    },
                    githubHeader = {
                        order = 5,
                        type = "header",
                        name = L("githubHeader"),
                    },
                    spacerAfterGithubHeader = {
                        order = 6,
                        type = "description",
                        width = "full",
                        name = "\n\n",
                    },
                    githubDesc = {
                        order = 7,
                        type = "description",
                        width = "full",
                        name = L("githubDesc"),
                    },
                    spacerAfterGithubDesc = {
                        order = 8,
                        type = "description",
                        width = "full",
                        name = "\n\n",
                    },
                    githubUrl = {
                        order = 9,
                        type = "input",
                        width = "full",
                        name = L("githubUrlLabel"),
                        get = function()
                            return "https://github.com/freqsli/ElvUI-Add-Little-More"
                        end,
                        set = function() end,
                    },
                },
            },
        },
    }
end

function Profiles.RebuildOptions()
    if not _G.ElvUI then return end
    local E = unpack(_G.ElvUI)
    if E and E.Options and E.Options.args then
        E.Options.args.AddLittleMoreElvUI = BuildOptionsTable()
        local registry = _G.LibStub and _G.LibStub("AceConfigRegistry-3.0", true)
        if registry then
            registry:NotifyChange("ElvUI")
        end
    end
end

function Profiles.List(...)
    EnsureDB()
    local values = {}
    for name in pairs(ELVUI_ALM.profiles) do
        values[name] = name
    end
    for i = 1, select("#", ...) do
        local excluded = select(i, ...)
        if excluded then values[excluded] = nil end
    end
    return values
end

function Profiles.Apply(previous)
    SyncActiveLocale()
    RefreshRareScannerTitleCache()
    lastDisplayedString = ""
    UpdateTag(true)
    RefreshPinDistance()
    RefreshAllPopups()
    Profiles.RebuildOptions()

    if previous.hideBlizzardDiff and not ELVUI_ALM.hideBlizzardDiff then
        print("|cff00b3ff[Add Little More]|r " .. L("reloadRequired"))
    end
    for _, key in ipairs({ "skinVehicleExitButton", "skinRareScannerButton", "skinAllTheThings" }) do
        if previous[key] ~= ELVUI_ALM[key] then
            PromptReloadForSkins()
            break
        end
    end
end

function Profiles.Switch(name)
    EnsureDB()
    if name == ELVUI_ALM.activeProfile or not ELVUI_ALM.profiles[name] then return end
    local previous = Profiles.Snapshot()
    Profiles.Store()
    Profiles.Load(name)
    Profiles.Apply(previous)
end

function Profiles.Create(name)
    EnsureDB()
    name = strtrim(name or "")
    if name == "" then return end
    if not ELVUI_ALM.profiles[name] then
        ELVUI_ALM.profiles[name] = Profiles.Snapshot()
    end
    Profiles.Switch(name)
end

function Profiles.CopyFrom(name)
    EnsureDB()
    if name == ELVUI_ALM.activeProfile or not ELVUI_ALM.profiles[name] then return end
    local previous = Profiles.Snapshot()
    local active = ELVUI_ALM.activeProfile
    ELVUI_ALM.profiles[active] = Profiles.CopyValue(ELVUI_ALM.profiles[name])
    Profiles.Load(active)
    Profiles.Apply(previous)
end

function Profiles.Delete(name)
    EnsureDB()
    if name == ELVUI_ALM.activeProfile or name == Profiles.defaultName then return end
    ELVUI_ALM.profiles[name] = nil
    for character, profile in pairs(ELVUI_ALM.profileKeys) do
        if profile == name then
            ELVUI_ALM.profileKeys[character] = Profiles.defaultName
        end
    end
    Profiles.RebuildOptions()
end

Profiles.prefix = "!ALM1!"

Profiles.anchors = {
    TOPLEFT = true, TOP = true, TOPRIGHT = true,
    LEFT = true, CENTER = true, RIGHT = true,
    BOTTOMLEFT = true, BOTTOM = true, BOTTOMRIGHT = true,
}

Profiles.outlines = { NONE = true, OUTLINE = true, THICKOUTLINE = true, MONOCHROMEOUTLINE = true }

function Profiles.Libs()
    if not _G.LibStub then return nil end
    local serializer = _G.LibStub("AceSerializer-3.0", true)
    local deflate = _G.LibStub("LibDeflate", true)
    if not serializer or not deflate then return nil end
    return serializer, deflate
end

function Profiles.Print(message)
    print("|cff00b3ff[Add Little More]|r " .. message)
end

function Profiles.Export()
    EnsureDB()
    local serializer, deflate = Profiles.Libs()
    if not serializer then return L("profileLibError") end
    local serialized = serializer:Serialize({
        name = ELVUI_ALM.activeProfile,
        settings = Profiles.Snapshot(),
    })
    return Profiles.prefix .. deflate:EncodeForPrint(deflate:CompressDeflate(serialized))
end

function Profiles.Decode(text)
    local serializer, deflate = Profiles.Libs()
    if not serializer then return nil, "profileLibError" end
    text = (text or ""):gsub("%s+", "")
    if text:sub(1, #Profiles.prefix) ~= Profiles.prefix then
        return nil, "profileImportError"
    end
    local decoded = deflate:DecodeForPrint(text:sub(#Profiles.prefix + 1))
    local serialized = decoded and deflate:DecompressDeflate(decoded)
    if not serialized then return nil, "profileImportError" end
    local ok, data = serializer:Deserialize(serialized)
    if not ok or type(data) ~= "table" or type(data.settings) ~= "table" then
        return nil, "profileImportError"
    end
    return data
end

function Profiles.IsHex(value)
    return type(value) == "string" and value:match("^%x%x%x%x%x%x$") ~= nil
end

function Profiles.CleanDiffs(diffs)
    local clean = {}
    for id, custom in pairs(diffs) do
        if DEFAULT_DIFFS[id] and type(custom) == "table" then
            local entry = {}
            if type(custom.tag) == "string" then entry.tag = custom.tag end
            if Profiles.IsHex(custom.color) then entry.color = custom.color end
            clean[id] = entry
        end
    end
    return clean
end

function Profiles.Clean(settings)
    local clean = {}
    for _, key in ipairs(Profiles.Keys()) do
        local value = settings[key]
        local expected = key == "skinRareScannerButton" and "boolean" or type(DEFAULTS[key])
        if type(value) == expected then
            clean[key] = value
        end
    end
    for _, key in ipairs({ "point", "relPoint" }) do
        if not Profiles.anchors[clean[key] or ""] then clean[key] = nil end
    end
    for _, key in ipairs({ "fontSize", "pinFontSize" }) do
        if clean[key] and not (clean[key] >= 8 and clean[key] <= 28) then clean[key] = nil end
    end
    for _, key in ipairs({ "x", "y", "pinOffsetY" }) do
        if clean[key] and not (math.abs(clean[key]) <= 10000) then clean[key] = nil end
    end
    if clean.language ~= "en" and clean.language ~= "pl" then clean.language = nil end
    if clean.pinUnit ~= "meters" and clean.pinUnit ~= "inches" then clean.pinUnit = nil end
    if not Profiles.outlines[clean.outline or ""] then clean.outline = nil end
    if not Profiles.IsHex(clean.pinColor) then clean.pinColor = nil end
    if clean.customDiffs then clean.customDiffs = Profiles.CleanDiffs(clean.customDiffs) end
    return clean
end

function Profiles.FreeName(name)
    name = type(name) == "string" and strtrim((name:gsub("|", ""))) or ""
    if name == "" then name = "Import" end
    local candidate, index = name, 1
    while ELVUI_ALM.profiles[candidate] do
        index = index + 1
        candidate = name .. " (" .. index .. ")"
    end
    return candidate
end

function Profiles.Import(text)
    EnsureDB()
    if strtrim(text or "") == "" then return end
    local data, errorKey = Profiles.Decode(text)
    if not data then
        Profiles.Print(L(errorKey))
        return
    end
    local name = Profiles.FreeName(data.name)
    ELVUI_ALM.profiles[name] = Profiles.Clean(data.settings)
    Profiles.Switch(name)
    Profiles.Print(L("profileImported"):format(name))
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
            HookRareScannerDisplaySkin()
            HookAllTheThingsSkin()
        elseif loadedName == "ElvUI" then
            RegisterElvUIOptions()
            UpdateTag(true)
            HookVehicleExitButtonSkin()
            HookRareScannerDisplaySkin()
            HookAllTheThingsSkin()
        elseif loadedName == "Blizzard_MainMenuBar" or loadedName == "Blizzard_ActionBar" then
            HookVehicleExitButtonSkin()
        elseif loadedName == "RareScanner" then
            HookRareScannerDisplaySkin()
        elseif loadedName == "AllTheThings" then
            HookAllTheThingsSkin()
        end
        return
    end

    EnsureDB()
    RegisterElvUIOptions()
    if event == "PLAYER_LOGIN" then
        HookRareScannerDisplaySkin()
        HookAllTheThingsSkin()
        UpdateTag(true)
    elseif event == "PLAYER_ENTERING_WORLD" then
        if ELVUI_ALM.skinRareScannerButton then
            HookRareScannerDisplaySkin()
        end
        if ELVUI_ALM.skinAllTheThings then
            HookAllTheThingsSkin()
        end
        UpdateTag(true)
    end
end)
