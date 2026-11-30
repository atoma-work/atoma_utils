
---@type AtomaLib.Client.API, AtomaLib.Shared.API
local clApi, shApi = require "@atoma_lib.client.cl_api", require "@atoma_lib.shared.sh_api"
local apiShCfg = shApi.Config

---@class AtomaUtils.Client.Api
local api = {

    ---@type AtomaUtils.Client.Modules.Framework
    Framework = require ("@atoma_utils.client.modules._framework." .. apiShCfg.framework),

    Dev = {

        ---@type AtomaUtils.Client.Modules.Dev.EntityPlacer
        EntityPlacer = require "@atoma_utils.client.modules.dev.entityplacer",

        ---@type AtomaUtils.Client.Modules.Dev.EntityPlacerConfigBuilder
        EntityPlacerConfigBuilder = require "@atoma_utils.client.modules.dev.entityplacerConfigBuilder",
    },

    ---@type AtomaUtils.Client.Modules.Inventory
    Inventory = require ("@atoma_utils.client.modules.inventory." .. apiShCfg.inventory),

    Target = {

        ---@type AtomaUtils.Client.Modules.Target
        Target = require ("@atoma_utils.client.modules.target." .. apiShCfg.target),

        ---@type AtomaUtils.Client.Modules.Target.TargetOptionsConfigBuilder
        OptionConfigBuilder = require "@atoma_utils.client.modules.target._configBuilder"
    },

    ---@type AtomaUtils.Client.Modules.Medical
    Medical = require ("@atoma_utils.client.modules.medical." .. apiShCfg.medical),

    ---@type AtomaUtils.Client.Modules.VehicleFuel
    VehicleFuel = require ("@atoma_utils.client.modules.vehiclefuel." .. apiShCfg.vehiclefuel),

    ---@type AtomaUtils.Client.Modules.Notify
    Notify = require ("@atoma_utils.client.modules.notify." .. apiShCfg.notify),

    ---@type AtomaUtils.Client.Modules.Status
    Status = require ("@atoma_utils.client.modules.status." .. apiShCfg.framework),

    ---@type AtomaUtils.Client.Modules.Clothing
    Clothing = require ("@atoma_utils.client.modules.clothing." .. apiShCfg.clothing),

    ---@type AtomaUtils.Client.Modules.NameTag
    NameTag = require ("@atoma_utils.client.modules.nametag." .. apiShCfg.nametag),

    ---@type AtomaUtils.Client.Modules.Raycast
    Raycast = require "@atoma_utils.client.modules.raycast",

    ---@type AtomaUtils.Client.Modules.HelpText
    HelpText = require "@atoma_utils.client.modules.helptext"
}

return api