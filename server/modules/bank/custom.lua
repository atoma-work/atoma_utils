
---@type atoma_lib.Shared.API
local shApi = require "@atoma_lib.shared.sh_api"
local apiShCfg = shApi.Config
local bankType = apiShCfg.bank

local apiShEnums = shApi.Enums
local bankTypes = apiShEnums.BankTypes

if bankType ~= bankTypes.custom then
    return
end

---@type atoma_utils.Server.Modules.Bank
---@diagnostic disable-next-line: missing-fields
local CUSTOM_BANKING = {}

function CUSTOM_BANKING:getAccount(society)

    -- callers read .money, so keep the shape
    return {
        money = 0,
    }
end

return CUSTOM_BANKING