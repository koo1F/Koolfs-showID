local showIds = Config.showIds

RegisterNetEvent("idDisplay:updateAll", function(toggle)
    showIds = toggle
end)

local function toggleIds()
    if Config.globalToggle then
        TriggerServerEvent("idDisplay:toggle")
    else
        showIds = not showIds
    end
end

RegisterCommand(Config.commands, toggleIds, false)
RegisterKeyMapping(Config.commands, "Toggle Player IDs Display", "keyboard", Config.toggleKey)

CreateThread(function()
    while true do
        if showIds then
            local myPed = PlayerPedId()
            local myCoords = GetEntityCoords(myPed)

            for _, player in ipairs(GetActivePlayers()) do
                local ped = GetPlayerPed(player)
                if DoesEntityExist(ped) and not IsEntityDead(ped) then
                    local coords = GetEntityCoords(ped)
                    local distance = #(myCoords - coords)

                    if distance <= Config.displayDistance or player == PlayerId() then
                        local serverId = GetPlayerServerId(player)
                        local playerName = GetPlayerName(player)
                        local talking = NetworkIsPlayerTalking(player)

                        local text = ("%d | %s"):format(serverId, playerName)
                        local color = talking and Config.talkingColor or Config.normalColor

                        local zOffset = (player == PlayerId()) and 1.2 or 1.0
                        DrawText3D(coords.x, coords.y, coords.z + zOffset, text, color)
                    end
                end
            end

            Wait(0)
        else
            Wait(500)
        end
    end
end)

function DrawText3D(x, y, z, text, rgb)
    local onScreen, _x, _y = World3dToScreen2d(x, y, z)
    if onScreen then
        local px, py, pz = table.unpack(GetGameplayCamCoords())
        local dist = #(vector3(px, py, pz) - vector3(x, y, z))
        if dist <= 0.01 then
            dist = 0.01
        end
        local scale = (1 / dist) * 1.5

        SetTextScale(scale, scale)
        SetTextFont(4)
        SetTextProportional(1)
        SetTextColour(rgb[1], rgb[2], rgb[3], 215)
        SetTextEntry("STRING")
        SetTextCentre(1)
        AddTextComponentString(text)
        DrawText(_x, _y)
    end
end
