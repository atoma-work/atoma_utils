
---@type AtomaLib.Server.API, AtomaLib.Shared.API
local svApi, shApi = require "@atoma_lib.server.sv_api", require "@atoma_lib.shared.sh_api"
local apiShCfg = shApi.Config

---@class AtomaUtils.Server.Api
local api = {

    ---@type AtomaUtils.Server.Modules.Framework
    Framework = require ("@atoma_utils.server.modules._framework." .. apiShCfg.framework),

    ---@type AtomaUtils.Server.Modules.Inventory
    Inventory = require ("@atoma_utils.server.modules.inventory." .. apiShCfg.inventory),

    ---@type AtomaUtils.Server.Modules.Bank
    Bank = require ("@atoma_utils.server.modules.bank." .. apiShCfg.bank),

    ---@type AtomaUtils.Server.Modules.Medical
    Medical = require ("@atoma_utils.server.modules.medical." .. apiShCfg.medical),

    ---@type AtomaUtils.Server.Modules.Door
    Door = require ("@atoma_utils.server.modules.door." .. apiShCfg.door),

    ---@type AtomaUtils.Server.Modules.VehicleKeys
    VehicleKeys = require ("@atoma_utils.server.modules.vehiclekeys." .. apiShCfg.vehiclekeys ),

    Dispatch = {

        ---@type AtomaUtils.Server.Modules.Dispatch
        Dispatch = require ("@atoma_utils.server.modules.dispatch." .. apiShCfg.dispatch),

        ---@type AtomaUtils.Server.modules.Dispatch.ConfigBuilder
        DispatchConfigBuilder = require "@atoma_utils.server.modules.dispatch._configBuilder",
    },

    ---@type AtomaUtils.Server.Modules.Notify
    Notify = require ("@atoma_utils.server.modules.notify." .. apiShCfg.notify),

    ---@type AtomaUtils.Server.Modules.Clothing
    Clothing = require ("@atoma_utils.server.modules.clothing." .. apiShCfg.clothing),

    ---@type AtomaUtils.Server.Modules.Garage
    Garage = require ("@atoma_utils.server.modules.garage." .. apiShCfg.garage),

    ---@type AtomaUtils.Server.Modules.NameTag
    NameTag = require ("@atoma_utils.server.modules.nametag." .. apiShCfg.nametag),

    WebHook = {

        ---@type AtomaUtils.Server.Modules.WebHook.WebHook
        WebHook = require "@atoma_utils.server.modules.webhook.sv_webhook",

        ---@type AtomaUtils.Server.Modules.WebHook.EmbedOptionsBuilder
        EmbedOptionsBuilder = require "@atoma_utils.server.modules.webhook.sv_embedOptionsBuilder",

        ---@type AtomaUtils.Server.Modules.WebHook.ComponentsBuilder
        ComponentsBuilder = require "@atoma_utils.server.modules.webhook.sv_componentsBuilder",
    },
}

return api