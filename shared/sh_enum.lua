
---@class AtomaUtils.Shared.Enum
local enum = {}

---@enum AtomaUtils.Shared.Enum.Status
enum.status = {
    default = "default",
}

---@enum AtomaUtils.Shared.Enum.PlaceEntityTypes
enum.placeentityTypes = {
    object = "object",
    ped = "ped",
    vehicle = "vehicle",
}

---@enum AtomaUtils.Shared.Enum.GarageVehicleStates
enum.garageVehicleStates = {
    out = "out",
    stored = "stored",
    impounded = "impounded",
}



return enum