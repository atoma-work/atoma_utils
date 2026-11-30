
---@type atoma_lib.Client.API, atoma_lib.Shared.API
local clApi, shApi = require "@atoma_lib.client.cl_api", require "@atoma_lib.shared.sh_api"
local apiShCfg = shApi.Config

---@class atoma_utils.Client.Api
local api = {

    ---@type atoma_utils.Client.Modules.Framework
    Framework = require ("@atoma_utils.client.modules._framework." .. apiShCfg.framework),

    Dev = {

        ---@type atoma_utils.Client.Modules.Dev.EntityPlacer
        EntityPlacer = require "@atoma_utils.client.modules.dev.entityplacer",

        ---@type atoma_utils.Client.Modules.Dev.EntityPlacerConfigBuilder
        EntityPlacerConfigBuilder = require "@atoma_utils.client.modules.dev.entityplacerConfigBuilder",
    },

    ---@type atoma_utils.Client.Modules.Inventory
    Inventory = require ("@atoma_utils.client.modules.inventory." .. apiShCfg.inventory),

    Target = {

        ---@type atoma_utils.Client.Modules.Target
        Target = require ("@atoma_utils.client.modules.target." .. apiShCfg.target),

        ---@type atoma_utils.Client.Modules.Target.TargetOptionsConfigBuilder
        OptionConfigBuilder = require "@atoma_utils.client.modules.target._configBuilder"
    },

    ---@type atoma_utils.Client.Modules.Medical
    Medical = require ("@atoma_utils.client.modules.medical." .. apiShCfg.medical),

    ---@type atoma_utils.Client.Modules.VehicleFuel
    VehicleFuel = require ("@atoma_utils.client.modules.vehiclefuel." .. apiShCfg.vehiclefuel),

    ---@type atoma_utils.Client.Modules.Notify
    Notify = require ("@atoma_utils.client.modules.notify." .. apiShCfg.notify),

    ---@type atoma_utils.Client.Modules.Status
    Status = require ("@atoma_utils.client.modules.status." .. apiShCfg.framework),

    ---@type atoma_utils.Client.Modules.Clothing
    Clothing = require ("@atoma_utils.client.modules.clothing." .. apiShCfg.clothing),

    ---@type atoma_utils.Client.Modules.NameTag
    NameTag = require ("@atoma_utils.client.modules.nametag." .. apiShCfg.nametag),

    ---@type atoma_utils.Client.Modules.Raycast
    Raycast = require "@atoma_utils.client.modules.raycast",

    ---@type atoma_utils.Client.Modules.HelpText
    HelpText = require "@atoma_utils.client.modules.helptext"
}

return api