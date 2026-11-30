
---@type atoma_lib.Shared.API
local shApi = require "@atoma_lib.shared.sh_api"
local apiShCfg = shApi.Config
local doorType = apiShCfg.door

local apiShEnums = shApi.Enums
local doorTypes = apiShEnums.DoorTypes

if doorType ~= doorTypes.ox then
    return
end

local ox_doorlock = exports.ox_doorlock

---@type atoma_utils.Server.Modules.Door
---@diagnostic disable-next-line: missing-fields
local OX_DOOR = {}

function OX_DOOR:getDoor(doorId)
    return ox_doorlock:getDoor(doorId)
end

function OX_DOOR:getDoorFromName(name)
    return ox_doorlock:getDoorFromName(name)
end

function OX_DOOR:getAllDoors()
    return ox_doorlock:getAllDoors()
end

function OX_DOOR:setDoorState(doorId, state)
    return ox_doorlock:setDoorState(doorId, state) == true
end

return OX_DOOR