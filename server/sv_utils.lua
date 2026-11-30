
---@type atoma_lib.Server.API, atoma_lib.Shared.API
local svApi, shApi = require "@atoma_lib.server.sv_api", require "@atoma_lib.shared.sh_api"

---@type atoma_utils.Shared.Config, atoma_utils.Server.Config
local shCfg, svCfg = require "@atoma_utils.config.sh_config", require "@atoma_utils.config.sv_config"

---@class atoma_utils.Server.Utils
local utils = {}


---[[
---     Debug output
---]]
function utils:debugPrint(...)
    if svCfg.debugMode == true then
        print(...)
    end
end

return utils