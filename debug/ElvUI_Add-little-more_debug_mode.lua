local ADDON_NAME = ...

local YARDS_TO_METERS = 0.9144

local DEBUG_LOCALES = {
    en = {
        warning = "|cffff3838[Add Little More - Debug Mode]|r Warning: This is a diagnostic build (Debug Mode). If you don't need it right now, disable it — and ideally remove this part of addon",
    },
    pl = {
        warning = "|cffff3838[Add Little More - Debug Mode]|r Ostrzeżenie: to jest wersja diagnostyczna (Debug Mode). Jeśli nie potrzebujesz jej w danym momencie, wyłącz ją, a najlepiej usuń tą część addonu",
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
    if event == "PLAYER_LOGIN" then
        C_Timer.After(1.5, PrintDebugModeWarning)
    end
end)

local function GetDiagPinDistanceYards()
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

SLASH_ALMPININFO1 = "/almpininfo"
SlashCmdList["ALMPININFO"] = function()
    local navFrame = (C_Navigation and C_Navigation.GetFrame) and C_Navigation.GetFrame() or nil
    local stFrame = _G.SuperTrackedFrame
    local hasValid = (C_Navigation and C_Navigation.HasValidScreenPosition) and C_Navigation.HasValidScreenPosition() or nil
    local navDist = (C_Navigation and C_Navigation.GetDistance) and C_Navigation.GetDistance() or nil
    local hasWp = (C_Map and C_Map.HasUserWaypoint) and C_Map.HasUserWaypoint() or nil
    print("|cff00ccff[ALM Diagnostics pininfo]|r hasValid=" .. tostring(hasValid) .. " dist=" .. tostring(navDist) .. " hasWp=" .. tostring(hasWp))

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

SLASH_ALMPINSTATE1 = "/almpinstate"
SlashCmdList["ALMPINSTATE"] = function()
    local frame = _G.SuperTrackedFrame
    local distanceText = frame and frame.DistanceText
    local distanceYards = GetDiagPinDistanceYards()
    local distanceMeters = distanceYards and math.floor((distanceYards * YARDS_TO_METERS) + 0.5) or nil
    local shown = distanceText and distanceText.IsShown and distanceText:IsShown() or false
    local frameVisible = frame and frame.IsVisible and frame:IsVisible() or false
    local clamped = frame and frame.isClamped or false
    local value = distanceText and distanceText.GetText and distanceText:GetText() or ""
    print(string.format(
        "|cff00ccff[ALM Diagnostics state]|r enabled=%s frame=%s frameVisible=%s clamped=%s textObject=%s textShown=%s yards=%s meters=%s text=%s",
        tostring(ELVUI_ALM and ELVUI_ALM.showPinDistance),
        tostring(frame ~= nil),
        tostring(frameVisible),
        tostring(clamped),
        tostring(distanceText ~= nil),
        tostring(shown),
        tostring(distanceYards),
        tostring(distanceMeters),
        tostring(value)
    ))
end

SLASH_ALMVEHICLE1 = "/almvehicle"
SlashCmdList["ALMVEHICLE"] = function()
    local button = _G.MainMenuBarVehicleLeaveButton
    local prefix = "|cff00ccff[ALM Diagnostics vehicle]|r "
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
