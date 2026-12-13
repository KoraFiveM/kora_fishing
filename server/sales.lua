Kora.callback.register('kora_fishing:server:canOpenBuyerMenu', function(source, key)
    local location = type(key) == 'string'
            and Config.Locations
            and Config.Locations.buyer
            and Config.Locations.buyer.locations[key]
        or nil
    return location ~= nil and Kora.guard.near(source, location.coords, 5)
end)

RegisterServerEvent('kora_fishing:server:sellItem', function(key, item, number)
    local src = source
    if not Kora.guard.rate(src, 'fishing:sell', 10, 10000) then
        return
    end
    number = Kora.guard.amount(number, { min = 1, max = 1000 })
    local buyer = type(key) == 'string' and Config.Locations and Config.Locations.buyer
    local location = buyer and buyer.locations[key]
    local sellData = type(item) == 'string' and buyer and buyer.items[item] or nil
    if not number or not location or not sellData or not Kora.guard.near(src, location.coords, 5) then
        Kora.guard.violation(src, 'fishing.sell')
        return
    end

    if exports.kora_inventory:removeItem(src, sellData.item, number) then
        exports.kora_core:addMoney(src, 'cash', sellData.price * number)
    end
end)
