
---@type atoma_lib.Shared.API
local shApi = require "@atoma_lib.shared.sh_api"
local apiShCfg = shApi.Config
local notify = apiShCfg.notify

local apiShEnums = shApi.Enums
local notifyTypes = apiShEnums.NotifyTypes

if notify ~= notifyTypes.rec then
    return
end

---@type atoma_utils.Client.Modules.Notify
---@diagnostic disable-next-line: missing-fields
local REC_NOTIFY = {}

function REC_NOTIFY:trigger(notifyType, title, msg, duration, playSound)
    -- the REC_Notify toast, the sound per type comes from its config
    exports.REC_Notify:notify({
        type        = notifyType,
        title       = title,
        description = msg,
        duration    = duration,
        playSound   = playSound,
    })
    return true
end

return REC_NOTIFY
