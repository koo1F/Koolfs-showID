local showIds = Config and Config.showIds or false

RegisterNetEvent("idDisplay:toggle", function()
    if not (Config and Config.globalToggle) then
        return
    end

    showIds = not showIds
    TriggerClientEvent("idDisplay:updateAll", -1, showIds)
end)
