local addonName, ns = ...

-- ====================================================
-- UI/CHARACTERSSETTINGS — Section paramètres de la vue Personnages
-- Injectée dans Paramètres via ns.RegisterSettingsSection.
-- ====================================================

local function Settings()
    AltViewerLogDB.settings = AltViewerLogDB.settings or {}
    return AltViewerLogDB.settings
end

ns.RegisterSettingsSection(function(card, y)
    local UI = ns.SettingsUI
    y = UI.Header(card, y, ns.L("SETTINGS_CHARS_TITLE"))
    y = UI.Checkbox(card, y, ns.L("SORT_POP"),
        function() return Settings().sortByPop or false end,
        function(v) Settings().sortByPop = v end)
    return y
end)
