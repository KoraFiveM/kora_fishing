Kora.callback.register('kora_fishing:client:confirmOpenShop', function(source, shopKey)
    local location = type(shopKey) == 'string'
            and Config.Shop
            and Config.Shop.locations
            and Config.Shop.locations[shopKey]
        or nil
    return location ~= nil and Kora.guard.near(source, location.coords, 5.0)
end)

RegisterNetEvent('kora_fishing:server:purchaseItem', function(shopKey, itemKey, amount)
    local src = source
    if not Kora.guard.rate(src, 'fishing:buy', 10, 10000) then
        return
    end
    amount = Kora.guard.amount(amount, { min = 1, max = 1000 })
    local shop = Config.Shop
    local location = type(shopKey) == 'string' and shop and shop.locations and shop.locations[shopKey] or nil
    local data = type(itemKey) == 'string' and shop and shop.items and shop.items[itemKey] or nil
    -- The shop shows "In Stock: <amount>" (client/shops.lua); never sell more in one purchase.
    if
        not amount
        or not location
        or not data
        or (data.amount and amount > data.amount)
        or not Kora.guard.near(src, location.coords, 5.0)
    then
        Kora.guard.violation(src, 'fishing.buy')
        return
    end
    if data.level then
        local level = (exports.kora_skills:getRep(src, 'fishing') or {}).level or 1
        if level < data.level then
            return
        end
    end
    local price, item = data.price, data.name
    local totalPrice = price * amount
    if totalPrice <= 0 then
        return
    end
    if not exports.kora_core:removeMoney(src, 'cash', totalPrice) then
        return
    end
    if exports.kora_inventory:addItem(src, item, amount) then
        return
    end
    local refunded, refundError =
        exports.kora_core:addMoney(src, 'cash', totalPrice, 'kora_fishing-purchase-refund', true)
    if not refunded then
        Kora.logging.error(
            'shop.refund_failed',
            'Purchase refund failed',
            { playerId = src, error = tostring(refundError) }
        )
    end
end)
