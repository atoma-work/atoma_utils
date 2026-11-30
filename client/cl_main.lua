
---@type atoma_utils.Shared.Events
local events = require "@atoma_utils.shared.sh_event"

---@type atoma_utils.Client.Api
local clUtilsApi = require "@atoma_utils.client.cl_api"

RegisterNetEvent(events.client.kill, function (...)
    SetEntityHealth(cache.ped, 0)
end)

RegisterNetEvent(events.client.clothingOpenMenu, function (fullCustomization)
    clUtilsApi.Clothing:openMenu(nil, fullCustomization)
end)

RegisterNetEvent(events.client.clothingLoadOutfit, function (clothingData)
    if clothingData ~= nil then
        clUtilsApi.Clothing:setClothing(clothingData)
    end
end)