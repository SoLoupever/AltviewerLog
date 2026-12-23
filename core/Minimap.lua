local addonName, ns = ...

-- ====================================================
-- CORE/MINIMAP — Icône minimap (LibDBIcon)
-- Rôle UNIQUE : enregistrer l'icône minimap.
-- ====================================================

function ns.InitMinimap()
    local LibDBIcon = LibStub("LibDBIcon-1.0", true)
    if not LibDBIcon or not ns.launcher then return end
    LibDBIcon:Register("AltViewerLog", ns.launcher, AltViewerLogDB.minimap)
end
