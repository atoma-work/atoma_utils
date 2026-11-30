
---[[
---     Support REC_Core
---     read from the player metadata, a missing key hides the gauge
---]]

---@type atoma_lib.Shared.API
local shApi = require "@atoma_lib.shared.sh_api"
local apiShCfg = shApi.Config
local framework = apiShCfg.framework

local apiShEnums = shApi.Enums
local frameworkTypes = apiShEnums.FrameworkTypes

if framework ~= frameworkTypes.rec then
    return
end

local REC_Core = exports.REC_Core

---@type atoma_utils.Client.Modules.Status
---@diagnostic disable-next-line: missing-fields
local REC = {}

function REC:get(name)

    if REC_Core:isLoaded() == false then
        return nil
    end

    return tonumber(REC_Core:getMetadata(name))
end

return REC
