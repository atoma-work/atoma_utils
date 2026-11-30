
---@type atoma_utils.Server.Config
local shCfg = require "@atoma_utils.config.sh_config"

---@class atoma_utils.Client.Utils
local utils = {}



---[[
---     Debug output
---]]
---@param context string
function utils:debugPrint(context, ...)
    if shCfg.debugMode == true then
        print(context, ...)
    end
end

return utils