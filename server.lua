-- NYRA-I server patches: the client reports blocked scenarios on itself.
-- A single report can be a false positive (emotes, map props), so only repeated reports drop.
local WINDOW_SECONDS = 60
local MAX_REPORTS = 3

local reports = {} -- [src] = { timestamps }

RegisterNetEvent('Security:Exploits', function()
    local src = source
    local now = os.time()
    local list = reports[src] or {}
    for i = #list, 1, -1 do
        if now - list[i] > WINDOW_SECONDS then table.remove(list, i) end
    end
    list[#list + 1] = now
    reports[src] = list
    if GetResourceState('core') == 'started' then
        pcall(function() exports.core:Log('WARN', ('Blocked scenario reported (%s/%s)'):format(#list, MAX_REPORTS), src) end)
    end
    if #list >= MAX_REPORTS then
        reports[src] = nil
        DropPlayer(src, 'Illegal scenario / crash attempt detected.')
    end
end)

AddEventHandler('playerDropped', function()
    reports[source] = nil
end)
