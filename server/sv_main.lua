
---@type atoma_utils.Shared.Events
local events = require "@atoma_utils.shared.sh_event"

---@type atoma_utils.Server.Api
local svUtilsApi = require "@atoma_utils.server.sv_api"

RegisterNetEvent(events.server.clothingSaveOutfit, function (name, clothingData)
    local src = source

    if svUtilsApi.Framework.getCitizenIdByPlayerId == nil then
        return
    end

    local citizenId = svUtilsApi.Framework:getCitizenIdByPlayerId(src)
    if citizenId == nil then
        return
    end

    svUtilsApi.Clothing:saveOutfit(citizenId, name, clothingData)
end)

RegisterNetEvent(events.server.clothingRequestOutfit, function (name)
    local src = source

    if svUtilsApi.Framework.getCitizenIdByPlayerId == nil then
        return
    end

    local citizenId = svUtilsApi.Framework:getCitizenIdByPlayerId(src)
    if citizenId == nil then
        return
    end

    local clothingData = svUtilsApi.Clothing:loadOutfit(citizenId, name)
    if clothingData ~= nil then
        TriggerClientEvent(events.client.clothingLoadOutfit, src, clothingData)
    end
end)
