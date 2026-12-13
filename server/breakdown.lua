Kora.callback.register('kora_fishing:server:openRefineMenu', function(source, key)
    local location = type(key) == 'string'
            and Config.Locations
            and Config.Locations.breakdown
            and Config.Locations.breakdown.locations[key]
        or nil
    return location ~= nil and Kora.guard.near(source, location.coords, 5)
end)

RegisterServerEvent('kora_fishing:server:refineItem', function(key, item)
    local src = source
    if not Kora.guard.rate(src, 'fishing:refine', 10, 10000) then
        return
    end
    local breakdown = Config.Locations and Config.Locations.breakdown
    local location = type(key) == 'string' and breakdown and breakdown.locations[key] or nil
    local refineData = type(item) == 'string' and breakdown and breakdown.items[item] or nil
    if not location or not refineData or not Kora.guard.near(src, location.coords, 5) then
        Kora.guard.violation(src, 'fishing.refine')
        return
    end
    local bd = breakdown
    local item, rank = refineData.item, refineData.rank
    local give = {}
    if not exports.kora_inventory:removeItem(src, item, 1) then
        return
    end
    repeat
        Wait(0)
        rank = rank - 1
        local giveItem = bd.receiveItems[math.random(#bd.receiveItems)]
        local amount = math.random(bd.receiveAmounts.min, bd.receiveAmounts.max)
        give[#give + 1] = { item = giveItem, amount = amount }
    until rank == 0
    for _, itemData in ipairs(give) do
        exports.kora_inventory:addItem(src, itemData.item, itemData.amount)
    end
end)
