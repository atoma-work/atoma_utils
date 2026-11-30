
---@class atoma_utils.Shared.Enum
local enum = {}

---@enum atoma_utils.Shared.Enum.Status
enum.status = {
    default = "default",
}

---@enum atoma_utils.Shared.Enum.PlaceEntityTypes
enum.placeentityTypes = {
    object = "object",
    ped = "ped",
    vehicle = "vehicle",
}

---@enum atoma_utils.Shared.Enum.GarageVehicleStates
enum.garageVehicleStates = {
    out = "out",
    stored = "stored",
    impounded = "impounded",
}



return enum