
---@type atoma_lib.Shared.API
local shApi = require "@atoma_lib.shared.sh_api"
local apiShCfg = shApi.Config
local notify = apiShCfg.notify

local apiShEnums = shApi.Enums
local notifyTypes = apiShEnums.NotifyTypes

if notify ~= notifyTypes.custom then
    return
end

---@type atoma_utils.Client.Modules.Notify
---@diagnostic disable-next-line: missing-fields
local CUSTOM_NOTIFY = {}

function CUSTOM_NOTIFY:trigger(notifyType, title, msg, duration, playSound)
    
    return true
end

return CUSTOM_NOTIFY