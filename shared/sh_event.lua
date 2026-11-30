
---@type AtomaLib.Shared.API
local shApi = require "@atoma_lib.shared.sh_api"

---@type string
local prefix = GetCurrentResourceName()

---@class AtomaUtils.Shared.Events
local events = {

    client = {

        testSpawnEntity = "",

        kill = "",

        clothingOpenMenu = "",

        clothingLoadOutfit = "",
    },

    server = {

        clothingSaveOutfit = "",

        clothingRequestOutfit = "",

        callbacks = {


        },
    },
}

shApi.Functions:generateEventsName(prefix, events)

return events