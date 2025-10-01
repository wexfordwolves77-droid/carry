-- File: server.lua

RegisterServerEvent("carry:sync")
AddEventHandler("carry:sync", function(target)
    TriggerClientEvent("carry:syncTarget", target, source)
end)
