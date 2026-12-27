local addonName, ns = ...

-- Partagé par la minimap et LDB
ns.launcher = {
    type    = "launcher",
    label   = "AltViewerLog",
    tocname = addonName,
    icon    = "Interface\\AddOns\\AltViewerLog\\assets\\Logo_Alt.blp",
    OnClick = function(_, btn)
        if btn == "LeftButton" and ns.ToggleMainFrame then
            ns.ToggleMainFrame()
        end
    end,
    OnTooltipShow = function(tt)
        tt:AddLine("|cffffd700AltViewerLog|r")
        tt:AddLine("|cffffffff" .. ns.L("MINIMAP_SUBTITLE") .. "|r")
        tt:AddLine(" ")
        tt:AddLine("|cff808080" .. ns.L("MINIMAP_CLICK") .. "|r")
    end,
}
