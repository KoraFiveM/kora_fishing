local IMAGE_BASE = 'nui://kora_inventory/images/'
local appId = 'qb-fishing:catalog'
local inited = false

RegisterNetEvent('QBCore:Client:OnPlayerUnload', function()
    if Kora.nui.isAppOpen(appId) then
        Kora.nui.closeApp(appId)
    end
end)

local function currentFishingLevel()
    if not inited then
        return 1
    end
    return (exports.kora_skills:getRep('fishing') or {}).level or 1
end

local function sortedBaitNames(poleData)
    local names = {}
    for baitName in pairs(poleData.baits) do
        names[#names + 1] = baitName
    end
    table.sort(names, function(a, b)
        return (poleData.baits[a].level or 0) < (poleData.baits[b].level or 0)
    end)
    return names
end

local function buildFishItems(catchList, unlocked)
    local fishItems = {}
    for i = 1, #catchList do
        local fishName = catchList[i]
        local fishData = itemData(fishName)
        fishItems[#fishItems + 1] = {
            id = 'fish:' .. fishName,
            label = fishData and fishData.label or fishName,
            description = fishData and fishData.description or nil,
            image = fishData and fishData.image or nil,
            tone = unlocked and 'success' or 'neutral',
        }
    end
    return fishItems
end

local function buildBaitItems(poleName, poleData, level)
    local baitItems = {}
    local baitNames = sortedBaitNames(poleData)
    for i = 1, #baitNames do
        local baitName = baitNames[i]
        local baitData = poleData.baits[baitName]
        local requiredLevel = baitData.level or 0
        local unlocked = level >= requiredLevel
        local baitItemData = itemData(baitName)
        baitItems[#baitItems + 1] = {
            id = poleName .. ':' .. baitName,
            label = baitItemData and baitItemData.label or baitName,
            description = unlocked and Kora.lang('Catalog.unlocked', requiredLevel)
                or Kora.lang('Catalog.locked', requiredLevel),
            image = baitItemData and baitItemData.image or nil,
            tone = unlocked and 'success' or 'destructive',
            children = buildFishItems(baitData.catch, unlocked),
        }
    end
    return baitItems
end

local function buildPoleView(poleName, poleData, level)
    local poleItemData = itemData(poleName)
    return {
        id = poleName,
        label = poleItemData and poleItemData.label or poleName,
        icon = poleItemData and poleItemData.image or nil,
        content = {
            title = poleItemData and poleItemData.label or poleName,
            description = poleItemData and poleItemData.description or nil,
            blocks = {
                {
                    type = 'stats',
                    items = {
                        { label = Kora.lang('Catalog.your_level'), value = level, icon = 'Star' },
                        {
                            label = Kora.lang('Catalog.max_level'),
                            value = Config.fishing.maxLevel,
                            icon = 'Trophy',
                        },
                    },
                },
                {
                    type = 'list',
                    id = 'baits',
                    layout = 'list',
                    empty = Kora.lang('Catalog.no_baits'),
                    items = buildBaitItems(poleName, poleData, level),
                },
            },
        },
    }
end

local function buildNavigation()
    local level = currentFishingLevel()
    local nav = {}
    for poleName, poleData in pairs(Config.poles) do
        nav[#nav + 1] = buildPoleView(poleName, poleData, level)
    end
    table.sort(nav, function(a, b)
        return a.id < b.id
    end)
    return nav
end

Kora.nui.registerApp({
    id = appId,
    title = Kora.lang('Catalog.title'),
    description = Kora.lang('Catalog.description'),
    icon = 'Fish',
    layout = 'standard',
    width = 900,
    height = 640,
    footer = Kora.lang('Catalog.close'),
    navigation = buildNavigation(),
})

local function openFishingCatalog()
    if Kora.nui.isAppOpen(appId) then
        return
    end

    Kora.nui.updateApp(appId, { navigation = buildNavigation() })
    Kora.nui.openApp(appId)
end

RegisterCommand('fishcatalog', function()
    openFishingCatalog()
end, false)
inited = true
