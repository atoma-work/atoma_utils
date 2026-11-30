
---@type atoma_lib.Server.API, atoma_lib.Shared.API
local svApi, shApi = require "@atoma_lib.server.sv_api", require "@atoma_lib.shared.sh_api"
local apiShCfg = shApi.Config

---@class atoma_utils.Server.Api
local api = {

    ---@type atoma_utils.Server.Modules.Framework
    Framework = require ("@atoma_utils.server.modules._framework." .. apiShCfg.framework),

    ---@type atoma_utils.Server.Modules.Inventory
    Inventory = require ("@atoma_utils.server.modules.inventory." .. apiShCfg.inventory),

    ---@type atoma_utils.Server.Modules.Bank
    Bank = require ("@atoma_utils.server.modules.bank." .. apiShCfg.bank),

    ---@type atoma_utils.Server.Modules.Medical
    Medical = require ("@atoma_utils.server.modules.medical." .. apiShCfg.medical),

    ---@type atoma_utils.Server.Modules.Door
    Door = require ("@atoma_utils.server.modules.door." .. apiShCfg.door),

    ---@type atoma_utils.Server.Modules.VehicleKeys
    VehicleKeys = require ("@atoma_utils.server.modules.vehiclekeys." .. apiShCfg.vehiclekeys ),

    Dispatch = {

        ---@type atoma_utils.Server.Modules.Dispatch
        Dispatch = require ("@atoma_utils.server.modules.dispatch." .. apiShCfg.dispatch),

        ---@type atoma_utils.Server.modules.Dispatch.ConfigBuilder
        DispatchConfigBuilder = require "@atoma_utils.server.modules.dispatch._configBuilder",
    },

    ---@type atoma_utils.Server.Modules.Notify
    Notify = require ("@atoma_utils.server.modules.notify." .. apiShCfg.notify),

    ---@type atoma_utils.Server.Modules.Clothing
    Clothing = require ("@atoma_utils.server.modules.clothing." .. apiShCfg.clothing),

    ---@type atoma_utils.Server.Modules.Garage
    Garage = require ("@atoma_utils.server.modules.garage." .. apiShCfg.garage),

    ---@type atoma_utils.Server.Modules.NameTag
    NameTag = require ("@atoma_utils.server.modules.nametag." .. apiShCfg.nametag),

    WebHook = {

        ---@type atoma_utils.Server.Modules.WebHook.WebHook
        WebHook = require "@atoma_utils.server.modules.webhook.sv_webhook",

        ---@type atoma_utils.Server.Modules.WebHook.EmbedOptionsBuilder
        EmbedOptionsBuilder = require "@atoma_utils.server.modules.webhook.sv_embedOptionsBuilder",

        ---@type atoma_utils.Server.Modules.WebHook.ComponentsBuilder
        ComponentsBuilder = require "@atoma_utils.server.modules.webhook.sv_componentsBuilder",
    },
}

return api