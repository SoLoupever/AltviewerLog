local addonName, ns = ...

-- ====================================================
-- FONCTIONNALITE/KEYSTONE — Clé M+ sur la carte personnage
-- Source : lien keystone dans data.bags (scan ViewerLog_Items)
-- ====================================================

local WEEK = 7 * 86400
local STALE_HEX = "888888"

-- Retourne mapID, level de la clé stockée dans les sacs
local function ReadKeystone(data)
    local bags = data and data.bags
    if not bags then return end
    for bag = 0, 5 do
        local slots = bags[bag]
        if slots then
            for _, item in pairs(slots) do
                local link = item.link
                if link then
                    local mapID, level = link:match("|Hkeystone:%d+:(%d+):(%d+)")
                    if mapID then return tonumber(mapID), tonumber(level) end
                end
            end
        end
    end
end

-- Clé périmée si le perso ne s'est pas connecté depuis le reset hebdo
local function IsStale(data, isOnline)
    if isOnline then return false end
    local untilReset = C_DateAndTime.GetSecondsUntilWeeklyReset()
    local lastLogin = data and data.lastLogin
    if not untilReset or not lastLogin then return false end
    return lastLogin < time() + untilReset - WEEK
end

local function LevelHex(level)
    local col = C_ChallengeMode.GetKeystoneLevelRarityColor(level)
    if not col then return "ffffff" end
    return string.format("%02x%02x%02x",
        math.floor(col.r * 255 + 0.5),
        math.floor(col.g * 255 + 0.5),
        math.floor(col.b * 255 + 0.5))
end

local function GetText(card)
    local fs = card.keystoneText
    if fs then return fs end
    fs = card:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    fs:SetPoint("LEFT", card.statusText, "RIGHT", 6, 0)
    fs:SetWidth(230)
    fs:SetJustifyH("LEFT")
    fs:SetWordWrap(false)
    card.keystoneText = fs
    return fs
end

ns.RegisterCardDecorator(function(card, charName, realmName, data, isOnline)
    local fs = GetText(card)
    local mapID, level = ReadKeystone(data)
    if not mapID then
        fs:SetText("")
        fs:Hide()
        return
    end

    local name = C_ChallengeMode.GetMapUIInfo(mapID)
    local label = ns.L("KEYSTONE_LABEL"):format(level)
    if name then label = label .. " " .. name end

    local hex = IsStale(data, isOnline) and STALE_HEX or LevelHex(level)
    fs:SetText("|cff" .. hex .. label .. "|r")
    fs:Show()
end)
