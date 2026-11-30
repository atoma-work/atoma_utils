
---@type AtomaLib.Server.API, AtomaLib.Shared.API
local svApi, shApi = require "@atoma_lib.server.sv_api", require "@atoma_lib.shared.sh_api"

---@type AtomaUtils.Shared.Config, AtomaUtils.Server.Config
local shCfg, svCfg = require "@atoma_utils.config.sh_config", require "@atoma_utils.config.sv_config"

---@class AtomaUtils.Server.Utils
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