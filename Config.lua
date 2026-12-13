--[[
    XiusKillStreak tier list
    Modern World of Warcraft (Interface 120105, 120107)
    World of Warcraft Forever (Interface 16001)

    Tiers run from the easiest chain to the hardest.
    Each kill must land before that tier's countdown reaches zero.
    The next tier uses a shorter countdown.
]]

local ADDON_NAME, ns = ...

local XiusCore = _G.XiusCore or _G.XiusCoreSettingsLib
if not XiusCore and C_AddOns and C_AddOns.IsAddOnLoaded then
    local ok, loaded = pcall(C_AddOns.IsAddOnLoaded, "XiusCore")
    XiusCore = ok and loaded and true or false
end
if not XiusCore and IsAddOnLoaded then
    local ok, loaded = pcall(IsAddOnLoaded, "XiusCore")
    XiusCore = ok and loaded and true or false
end
if not XiusCore then
    return
end

ns.ADDON_NAME = ADDON_NAME
ns.TITLE_FONT = "Interface\\AddOns\\XiusKillStreak\\Font\\cfnightofthedamned\\CFNightOfTheDamned-Regular.ttf"
ns.SUB_FONT = "Interface\\AddOns\\XiusKillStreak\\Font\\bloodcrow\\bloodcrow.ttf"
ns.FALLBACK_FONT = "Fonts\\FRIZQT__.TTF"
ns.BASE_COUNTDOWN = 25

-- Shared addon tables. Methods stay on ns. Runtime fields stay on ns.State
-- (the same table). Static lookups live in ns.Data. Frames live in ns.UI.
ns.State = ns
ns.Fn = ns
ns.Data = {}
ns.UI = {}
ns.DEFAULTS = {
    enabled = true,
    unlocked = false,
    trackPvE = true,
    trackPvP = true,
    ignoreGray = false,
    resetTimer = 25,
    bannerScale = 1,
    fontScale = 1,
    previewTier = 10,
    sound = true,
    soundChannel = "Master",
    soundVolume = 100,
    chatAnnounce = false,
    announceChannel = "SELF",
    emoteAnnounce = false,
    emoteToken = "ROAR",
}

local pcall = pcall
local type = type

-- Lazy XiusCore services (SecretValue / CombatGate). Cached on ns so every
-- file shares one lookup without re-wrapping issecretvalue / InCombatLockdown.
function ns.CoreApi()
    return _G.XiusCore
end

function ns.SecretSvc()
    if ns._secretSvc then
        return ns._secretSvc
    end
    local core = ns.CoreApi()
    if core and core.UseService then
        local svc = core:UseService("SecretValue")
        if svc then
            ns._secretSvc = svc
            return svc
        end
    end
    return nil
end

function ns.CombatSvc()
    if ns._combatSvc then
        return ns._combatSvc
    end
    local core = ns.CoreApi()
    if core and core.UseService then
        local svc = core:UseService("CombatGate")
        if svc then
            ns._combatSvc = svc
            return svc
        end
    end
    return nil
end

function ns.IsSecret(value)
    local svc = ns.SecretSvc()
    if svc then
        return svc:IsSecret(value)
    end
    if value == nil then
        return false
    end
    local core = ns.CoreApi()
    if core and core.Hidden then
        return core:Hidden(value) and true or false
    end
    if issecretvalue then
        local ok, secret = pcall(issecretvalue, value)
        if ok then
            if secret then
                return true
            end
        elseif type(secret) == "string" and string.find(secret, "secret", 1, true) then
            return true
        end
    end
    if issecrettable then
        local ok, secret = pcall(issecrettable, value)
        if ok and secret then
            return true
        end
    end
    if canaccessvalue then
        local ok, can = pcall(canaccessvalue, value)
        if ok and not can then
            return true
        end
        if not ok and type(can) == "string" and string.find(can, "secret", 1, true) then
            return true
        end
    end
    return false
end

function ns.PlainNumber(value)
    local svc = ns.SecretSvc()
    if svc then
        if type(value) ~= "number" then
            return nil
        end
        return svc:ReadableNumber(value, nil)
    end
    if ns.IsSecret(value) or type(value) ~= "number" then
        return nil
    end
    return value
end

function ns.PlainString(value)
    local svc = ns.SecretSvc()
    if svc then
        return svc:ReadableString(value, nil)
    end
    if ns.IsSecret(value) or type(value) ~= "string" or value == "" then
        return nil
    end
    return value
end

function ns.Now()
    if not GetTime then
        return nil
    end
    local ok, now = pcall(GetTime)
    if not ok then
        return nil
    end
    return ns.PlainNumber(now)
end

function ns.InLockdown()
    local gate = ns.CombatSvc()
    if gate and gate.InCombat then
        return gate:InCombat() and true or false
    end
    if not InCombatLockdown then
        return false
    end
    local ok, locked = pcall(InCombatLockdown)
    if not ok or ns.IsSecret(locked) then
        return true
    end
    return locked == true
end

-- Queue protected UI work until combat ends via CombatGate (shared regen listener).
function ns.DeferCombat(key, fn)
    if type(fn) ~= "function" then
        return false
    end
    local gate = ns.CombatSvc()
    if gate and gate.Defer then
        return gate:Defer(key, fn)
    end
    if not ns.InLockdown() then
        pcall(fn)
        return true
    end
    -- Fallback queue when XiusCore CombatGate is unavailable.
    ns._deferFallback = ns._deferFallback or {}
    ns._deferFallback[key or ("anon-" .. tostring((ns._deferSeq or 0) + 1))] = fn
    if key == nil then
        ns._deferSeq = (ns._deferSeq or 0) + 1
    end
    ns._layoutNeedsRegenFlush = true
    if not ns._deferRegen then
        local regen = CreateFrame("Frame")
        regen:RegisterEvent("PLAYER_REGEN_ENABLED")
        regen:SetScript("OnEvent", function(self)
            if ns.InLockdown and ns.InLockdown() then
                return
            end
            local pending = ns._deferFallback
            ns._deferFallback = {}
            ns._layoutNeedsRegenFlush = false
            self:UnregisterEvent("PLAYER_REGEN_ENABLED")
            if type(pending) == "table" then
                for _, openFn in pairs(pending) do
                    pcall(openFn)
                end
            end
            if ns.FlushLayout then
                ns:FlushLayout()
            end
        end)
        ns._deferRegen = regen
    else
        ns._deferRegen:RegisterEvent("PLAYER_REGEN_ENABLED")
    end
    return true
end

ns.tiers = {
    {
        streakCount = 2,
        countdown = 22,
        title = "Double Kill",
        sound = "Interface\\AddOns\\XiusKillStreak\\Sounds\\double-kill.ogg",
    },
    {
        streakCount = 3,
        countdown = 18,
        title = "Triple Kill",
        sound = "Interface\\AddOns\\XiusKillStreak\\Sounds\\triple-kill.ogg",
    },
    {
        streakCount = 5,
        countdown = 15,
        title = "Multi Kill",
        sound = "Interface\\AddOns\\XiusKillStreak\\Sounds\\multi-kill.ogg",
    },
    {
        streakCount = 8,
        countdown = 12,
        title = "Mega Kill",
        sound = "Interface\\AddOns\\XiusKillStreak\\Sounds\\mega-kill.ogg",
    },
    {
        streakCount = 12,
        countdown = 10,
        title = "Ultra Kill",
        sound = "Interface\\AddOns\\XiusKillStreak\\Sounds\\ultra-kill.ogg",
    },
    {
        streakCount = 16,
        countdown = 8,
        title = "Monster Kill",
        sound = "Interface\\AddOns\\XiusKillStreak\\Sounds\\monster-kill.ogg",
    },
    {
        streakCount = 20,
        countdown = 6,
        title = "Godlike",
        sound = "Interface\\AddOns\\XiusKillStreak\\Sounds\\godlike.ogg",
    },
    {
        streakCount = 25,
        countdown = 5,
        title = "Holy Shit",
        sound = "Interface\\AddOns\\XiusKillStreak\\Sounds\\holy-shit.ogg",
    },
    {
        streakCount = 30,
        countdown = 4,
        title = "Finish Him",
        sound = "Interface\\AddOns\\XiusKillStreak\\Sounds\\finish-him.ogg",
    },
    {
        streakCount = 40,
        countdown = 3,
        title = "Toasty",
        sound = "Interface\\AddOns\\XiusKillStreak\\Sounds\\toasty.ogg",
    },
}

_G.XiusKillStreak = ns
_G.XiusKillStreak_Config = ns.tiers
