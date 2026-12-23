local addonName, ns = ...

-- Titan Panel et autres barres LDB
local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function(self)
    self:UnregisterAllEvents()

    local ldb = LibStub and LibStub("LibDataBroker-1.1", true)
    local launcher = ns.launcher
    if ldb and launcher then
        ldb:NewDataObject(addonName, launcher)
    end
end)
