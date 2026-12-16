local ADDON_NAME = ...

local YARDS_TO_METERS = 0.9144
local YARDS_TO_INCHES = 36

local DEBUG_LOCALES = {
    en = {
        warning = "|cffff3838[Add Little More - Debug Mode]|r Warning: This is a diagnostic build (Debug Mode). If you don't need it right now, disable it — and ideally remove this part of addon",
    },
    pl = {
        warning = "|cffff3838[Add Little More - Debug Mode]|r Ostrzeżenie: to jest wersja diagnostyczna (Debug Mode). Jeśli nie potrzebujesz jej w danym momencie, wyłącz ją, a najlepiej usuń tę część addonu",
    },
}

local function GetAddonLanguage()
    local lang = type(ELVUI_ALM) == "table" and ELVUI_ALM.language or nil
    if lang == "pl" or lang == "en" then
        return lang
    end
    if type(GetLocale) == "function" then
        local clientLocale = GetLocale()
        if clientLocale == "plPL" then
            return "pl"
        end
    end
    return "en"
end

local function PrintDebugModeWarning()
    if DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.AddMessage then
        local lang = GetAddonLanguage()
        local msg = (DEBUG_LOCALES[lang] and DEBUG_LOCALES[lang].warning) or DEBUG_LOCALES.en.warning
        DEFAULT_CHAT_FRAME:AddMessage(msg)
    end
end

local debugNoticeFrame = CreateFrame("Frame")
debugNoticeFrame:RegisterEvent("PLAYER_LOGIN")
debugNoticeFrame:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_LOGIN" and C_Timer and C_Timer.After then
        C_Timer.After(1.5, PrintDebugModeWarning)
    end
end)

local function SafeCall(fn, ...)
    if type(fn) ~= "function" then return nil end
    local ok, res = pcall(fn, ...)
    if ok then return res end
    return nil
end

local function GetDiagPinDistanceYards()
    if C_Navigation and C_Navigation.GetDistance then
        local distance = SafeCall(C_Navigation.GetDistance)
        if type(distance) == "number" and distance >= 0 and distance < 1e8 then
            return distance
        end
    end
    if C_Map and C_Map.HasUserWaypoint and C_Map.GetUserWaypointDistance then
        local hasWaypoint = SafeCall(C_Map.HasUserWaypoint)
        if hasWaypoint then
            local distance = SafeCall(C_Map.GetUserWaypointDistance)
            if type(distance) == "number" and distance >= 0 and distance < 1e8 then
                return distance
            end
        end
    end
    if C_SuperTrack and C_SuperTrack.GetSuperTrackedQuestID
        and C_QuestLog and C_QuestLog.GetDistanceSqToQuest then
        local questID = SafeCall(C_SuperTrack.GetSuperTrackedQuestID)
        if type(questID) == "number" and questID > 0 then
            local distanceSq = SafeCall(C_QuestLog.GetDistanceSqToQuest, questID)
            if type(distanceSq) == "number" and distanceSq >= 0 and distanceSq < 1e16 then
                return math.sqrt(distanceSq)
            end
        end
    end
    return nil
end

SLASH_ALMPININFO1 = "/almpininfo"
SlashCmdList["ALMPININFO"] = function()
    local navFrame = (C_Navigation and C_Navigation.GetFrame) and SafeCall(C_Navigation.GetFrame) or nil
    local stFrame = _G.SuperTrackedFrame
    local hasValid = (C_Navigation and C_Navigation.HasValidScreenPosition) and SafeCall(C_Navigation.HasValidScreenPosition) or nil
    local navDist = (C_Navigation and C_Navigation.GetDistance) and SafeCall(C_Navigation.GetDistance) or nil
    local hasWp = (C_Map and C_Map.HasUserWaypoint) and SafeCall(C_Map.HasUserWaypoint) or nil
    print("|cff00ccff[ALM Diagnostics pininfo]|r hasValid=" .. tostring(hasValid) .. " dist=" .. tostring(navDist) .. " hasWp=" .. tostring(hasWp))

    local function dumpFrame(label, f)
        if not f then
            print(label .. ": nil")
            return
        end
        local name = (f.GetName and SafeCall(f.GetName, f)) or "<anon>"
        local shown = f.IsShown and SafeCall(f.IsShown, f)
        local vis = f.IsVisible and SafeCall(f.IsVisible, f)
        local alpha = f.GetAlpha and SafeCall(f.GetAlpha, f)
        local effAlpha = f.GetEffectiveAlpha and SafeCall(f.GetEffectiveAlpha, f)
        local cx, cy
        if f.GetCenter then
            local ok, x, y = pcall(f.GetCenter, f)
            if ok then cx, cy = x, y end
        end
        local numReg = f.GetNumRegions and (SafeCall(f.GetNumRegions, f) or 0) or 0
        local numCh = f.GetNumChildren and (SafeCall(f.GetNumChildren, f) or 0) or 0
        print(string.format("%s (%s): shown=%s vis=%s a=%.2f ea=%.2f c=%s,%s reg=%d ch=%d",
            label, tostring(name), tostring(shown), tostring(vis), tonumber(alpha) or -1, tonumber(effAlpha) or -1,
            tostring(math.floor(cx or 0)), tostring(math.floor(cy or 0)), numReg, numCh))
        if f.GetRegions then
            local regs = { f:GetRegions() }
            for i, r in ipairs(regs) do
                if r then
                    local rType = r.GetObjectType and SafeCall(r.GetObjectType, r) or "?"
                    local rName = r.GetName and SafeCall(r.GetName, r) or "<anon>"
                    local rShown = r.IsShown and SafeCall(r.IsShown, r)
                    local rAlpha = r.GetAlpha and SafeCall(r.GetAlpha, r)
                    local atlas = (r.GetAtlas and SafeCall(r.GetAtlas, r)) or ""
                    print(string.format("  reg[%d] %s (%s): shown=%s a=%.2f atlas=%s",
                        i, rType, tostring(rName), tostring(rShown), tonumber(rAlpha) or -1, tostring(atlas)))
                end
            end
        end
    end

    dumpFrame("NavFrame", navFrame)
    dumpFrame("SuperTrackedFrame", stFrame)
end

SLASH_ALMPINSTATE1 = "/almpinstate"
SlashCmdList["ALMPINSTATE"] = function()
    local db = type(ELVUI_ALM) == "table" and ELVUI_ALM or {}
    local frame = _G.SuperTrackedFrame
    local distanceText = frame and frame.DistanceText
    local distanceYards = GetDiagPinDistanceYards()
    local unit = db.pinUnit or "meters"
    local converted = nil
    if distanceYards then
        if unit == "inches" then
            converted = math.floor((distanceYards * YARDS_TO_INCHES) + 0.5)
        else
            converted = math.floor((distanceYards * YARDS_TO_METERS) + 0.5)
        end
    end
    local shown = distanceText and distanceText.IsShown and SafeCall(distanceText.IsShown, distanceText) or false
    local hiddenFlag = distanceText and distanceText._almHidden or false
    local frameVisible = frame and frame.IsVisible and SafeCall(frame.IsVisible, frame) or false
    local clamped = frame and frame.isClamped or false
    local value = distanceText and distanceText.GetText and SafeCall(distanceText.GetText, distanceText) or ""
    print(string.format(
        "|cff00ccff[ALM Diagnostics state]|r enabled=%s unit=%s showUnit=%s font=%s size=%s frame=%s frameVisible=%s clamped=%s textObject=%s textShown=%s almHidden=%s yards=%s val=%s text=%s",
        tostring(db.showPinDistance),
        tostring(unit),
        tostring(db.showPinUnit),
        tostring(db.pinFontKey),
        tostring(db.pinFontSize),
        tostring(frame ~= nil),
        tostring(frameVisible),
        tostring(clamped),
        tostring(distanceText ~= nil),
        tostring(shown),
        tostring(hiddenFlag),
        tostring(distanceYards),
        tostring(converted),
        tostring(value)
    ))
end

SLASH_ALMVEHICLE1 = "/almvehicle"
SlashCmdList["ALMVEHICLE"] = function()
    local db = type(ELVUI_ALM) == "table" and ELVUI_ALM or {}
    local button = _G.MainMenuBarVehicleLeaveButton
    local prefix = "|cff00ccff[ALM Diagnostics vehicle]|r "
    local abCreateHooked = false
    local abUpdateHooked = false
    if _G.ElvUI then
        local E = unpack(_G.ElvUI)
        local AB = E and E.GetModule and E:GetModule("ActionBars", true)
        if AB then
            abCreateHooked = not not AB._almVehicleExitCreateHooked
            abUpdateHooked = not not AB._almVehicleExitUpdateHooked
        end
    end

    if not button then
        print(string.format("%sskinEnabled=%s MainMenuBarVehicleLeaveButton=nil abCreateHook=%s abUpdateHook=%s",
            prefix, tostring(db.skinVehicleExitButton), tostring(abCreateHooked), tostring(abUpdateHooked)))
        return
    end

    local normal = button:GetNormalTexture()
    local coords = normal and { normal:GetTexCoord() } or {}
    local possessVisible = C_ActionBar and C_ActionBar.IsPossessBarVisible and SafeCall(C_ActionBar.IsPossessBarVisible)
    local bar1 = _G.ElvUI_Bar1
    local bar1Button12 = _G.ElvUI_Bar1Button12

    print(string.format(
        "%sskinEnabled=%s onTaxi=%s canExit=%s shown=%s skinned=%s hooked=%s abCreateHook=%s abUpdateHook=%s backdrop=%s backdropShown=%s hover=%s possessBar=%s",
        prefix,
        tostring(db.skinVehicleExitButton),
        tostring(UnitOnTaxi and SafeCall(UnitOnTaxi, "player")),
        tostring(CanExitVehicle and SafeCall(CanExitVehicle)),
        tostring(button:IsShown()),
        tostring(button._almVehicleExitSkinned),
        tostring(button._almVehicleExitHooked),
        tostring(abCreateHooked),
        tostring(abUpdateHooked),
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

SLASH_ALMATTINFO1 = "/almattinfo"
SlashCmdList["ALMATTINFO"] = function()
    local db = type(ELVUI_ALM) == "table" and ELVUI_ALM or {}
    local att = _G.AllTheThings
    local prefix = "|cff00ccff[ALM Diagnostics att]|r "
    if not att then
        print(string.format("%sskinEnabled=%s AllTheThings=nil", prefix, tostring(db.skinAllTheThings)))
        return
    end

    local count = 0
    local skinnedCount = 0
    local cols = {
        att.Windows,
        att.windows,
        att.OpenWindows,
        att.openWindows,
        att.ChildWindows,
        att.childWindows,
    }
    local seen = {}
    for _, tbl in ipairs(cols) do
        if type(tbl) == "table" then
            for _, entry in pairs(tbl) do
                local win = (type(entry) == "table" and entry.GetObjectType) and entry
                    or (type(entry) == "table" and (rawget(entry, "frame") or rawget(entry, "window") or rawget(entry, "Window")))
                    or nil
                if win and not seen[win] then
                    seen[win] = true
                    count = count + 1
                    if win._almFullSkinned then
                        skinnedCount = skinnedCount + 1
                    end
                end
            end
        end
    end

    print(string.format("%sskinEnabled=%s windowsFound=%d fullSkinned=%d",
        prefix, tostring(db.skinAllTheThings), count, skinnedCount))
end
