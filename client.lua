-- Crash Patch (Ped Carry)

CreateThread(function()
    while true do
        Wait(0)

        local selfPed = PlayerPedId()
        
        for k,v in pairs(GetGamePool('CPed')) do
            if v ~= selfPed then
                if GetIsTaskActive(v, 165) then
                    ClearPedTasksImmediately(v)
                    DeleteEntity(v)
                end
            end
        end
    end
end)

-- Crash Patch (Scenarios)

local allowedScenarios = {
    [GetHashKey('PROP_HUMAN_SEAT_CHAIR')] = true,
}

CreateThread(function()
    while true do
        Wait(100)
        local ped = PlayerPedId()

        if IsPedUsingAnyScenario(ped) then
            local scenarioHash = Citizen.InvokeNative(0xA921AA820C25702F, ped)

            if scenarioHash and scenarioHash ~= 0 and not allowedScenarios[scenarioHash] then
                ClearPedTasksImmediately(ped)
                TriggerServerEvent("Security:Exploits")
            end
        end
    end
end)