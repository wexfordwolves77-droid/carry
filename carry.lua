-- File: client.lua

local isCarrying = false
local carriedPlayer = nil

RegisterCommand("carry", function()
    local closestPlayer, distance = GetClosestPlayer()
    if closestPlayer ~= -1 and distance < 3.0 then
        TriggerServerEvent("carry:sync", GetPlayerServerId(closestPlayer))
    else
        print("No player nearby to carry.")
    end
end, false)

RegisterNetEvent("carry:syncTarget")
AddEventHandler("carry:syncTarget", function(carrier)
    local carrierPed = GetPlayerPed(GetPlayerFromServerId(carrier))
    local targetPed = PlayerPedId()

    AttachEntityToEntity(targetPed, carrierPed, 11816, 0.0, 0.5, 0.0, 0.0, 0.0, 180.0, false, false, false, false, 2, true)
    RequestAnimDict("missfinale_c2mcs_1")
    while not HasAnimDictLoaded("missfinale_c2mcs_1") do
        Wait(100)
    end
    TaskPlayAnim(targetPed, "missfinale_c2mcs_1", "fin_c2_mcs_1_camman", 8.0, -8.0, -1, 49, 0, false, false, false)
    isCarrying = true
end)

RegisterNetEvent("carry:stop")
AddEventHandler("carry:stop", function()
    ClearPedTasks(PlayerPedId())
    DetachEntity(PlayerPedId(), true, false)
    isCarrying = false
end)

function GetClosestPlayer()
    local players = GetActivePlayers()
    local closestDistance = -1
    local closestPlayer = -1
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)

    for _, player in ipairs(players) do
        local targetPed = GetPlayerPed(player)
        if targetPed ~= playerPed then
            local targetCoords = GetEntityCoords(targetPed)
            local dist = #(playerCoords - targetCoords)
            if closestDistance == -1 or dist < closestDistance then
                closestDistance = dist
                closestPlayer = player
            end
        end
    end
    return closestPlayer, closestDistance
end
