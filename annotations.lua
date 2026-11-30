---@meta

---@class atoma_utils.Client.Modules.Framework
---@
---@field setOnPlayerLoaded fun(self: atoma_utils.Client.Modules.Framework, onPlayerLoaded: fun() )
---@field setOnPlayerUnLoaded fun(self: atoma_utils.Client.Modules.Framework, onPlayerUnLoaded: fun() )

---@class atoma_utils.Client.Modules.Inventory
---@field items fun(self: atoma_utils.Client.Modules.Inventory, name?: string): atoma_utils.Client.Modules.Inventory.Items.Return|nil
---@field getItemCount fun(self: atoma_utils.Client.Modules.Inventory, item: string, ): integer
---@field setIsBusy fun(self: atoma_utils.Client.Modules.Inventory, isBusy: boolean, ): boolean

---@class atoma_utils.Client.Modules.Inventory.Items.Return
---@field name string
---@field label string
---@field weight number
---@field stack boolean

---@class atoma_utils.Client.Modules.Medical
---@field isLastStand fun(self: atoma_utils.Client.Modules.Medical, ): boolean
---@field isDead fun(self: atoma_utils.Client.Modules.Medical, ): boolean
---@field kill fun(self: atoma_utils.Client.Modules.Medical, ): boolean

---@class atoma_utils.Client.Modules.Target
---@field addModel fun(self: atoma_utils.Client.Modules.Target, model: integer|integer[]|string|string[], options: atoma_utils.Client.Modules.Target.TargetOptionsConfig, ): boolean
---@field removeModel fun(self: atoma_utils.Client.Modules.Target, model: integer|integer[]|string|string[], ): boolean
---@field addLocalEntity fun(self: atoma_utils.Client.Modules.Target, entity: integer|integer[], options: atoma_utils.Client.Modules.Target.TargetOptionsConfig, ): boolean
---@field removeLocalEntity fun(self: atoma_utils.Client.Modules.Target, entity: integer|integer[], ): boolean

---@class atoma_utils.Client.Modules.VehicleFuel
---@field getFuel fun(self: atoma_utils.Client.Modules.VehicleFuel, vehicle: integer, ): integer
---@field setFuel fun(self: atoma_utils.Client.Modules.VehicleFuel, vehicle: integer, fuel: integer, ): boolean

---@class atoma_utils.Client.Modules.Notify
---@field trigger fun(self: atoma_utils.Client.Modules.Notify, notifyType: "success" | "info" | "warning" | "error", titile: string, msg: string, duration?: integer, playSound: boolean, ): boolean

---@class atoma_utils.Client.Modules.Status
---@field get fun(self: atoma_utils.Client.Modules.Status, name: "hunger" | "thirst" | "stress", ): number|nil # 0 to 100, 100 is full (stress 100 is the worst), nil when the framework has no such status

---@class atoma_utils.Client.Modules.Clothing
---@field getClothing fun(self: atoma_utils.Client.Modules.Clothing, ): table current ped components/props, shape depends on the adapter
---@field setClothing fun(self: atoma_utils.Client.Modules.Clothing, clothingData: table, ): boolean
---@field openMenu fun(self: atoma_utils.Client.Modules.Clothing, cb?: fun(clothingData: table|false), fullCustomization?: boolean, ): boolean opens the clothing customization menu for the local player, cb receives false when cancelled
---@field saveOutfit fun(self: atoma_utils.Client.Modules.Clothing, name: string, ): boolean persists the current clothing under name (per citizenId, resolved server side)
---@field loadOutfit fun(self: atoma_utils.Client.Modules.Clothing, name: string, ): boolean requests a previously saved outfit and applies it once it comes back

---@class atoma_utils.Client.Modules.NameTag
---@field getIsVisible fun(self: atoma_utils.Client.Modules.NameTag, playerId?: integer, ): boolean whether the player allows others to see the tag (own tag if no playerId), the setting value and not whether it is on the screen
---@field setVisible fun(self: atoma_utils.Client.Modules.NameTag, visible: boolean, ): boolean sets the visible setting of your own tag, false when it is not loaded yet or rejected
---@field getTitle fun(self: atoma_utils.Client.Modules.NameTag, playerId?: integer, ): string|nil "" = no title, nil = not loaded
---@field getNameTag fun(self: atoma_utils.Client.Modules.NameTag, playerId?: integer, ): atoma_utils.Client.Modules.NameTag.Info|nil copy of the tag info (own tag if no playerId)

---@class atoma_utils.Client.Modules.NameTag.Info
---@field playerId integer
---@field firstName string
---@field lastName string
---@field visible boolean
---@field displayJob boolean
---@field displayId boolean
---@field isBeginner boolean
---@field title string
---@field routingBucket integer
---@field label? string may contain the job emoji

---@class atoma_utils.Server.Modules.Framework.DoesRequiredJobsExist.Args.Job
---@field ranks table<integer, true>
---@field onDutyOnly boolean
---@

---@class atoma_utils.Server.Modules.Framework
---@field getPlayers fun(self: atoma_utils.Server.Modules.Framework,  ): atoma_utils.Server.Modules.Framework.GetPlayers.Return[]
---@field getPlayerData fun(self: atoma_utils.Server.Modules.Framework, playerId: integer): atoma_utils.Server.Modules.Framework.GetPlayers.Return.PlayerData|nil
---@field getCitizenIdByPlayerId fun(self: atoma_utils.Server.Modules.Framework, playerId: integer): string|nil
---@field getMoneys fun(self: atoma_utils.Server.Modules.Framework, playerId: integer): table<atoma_utils.Server.Modules.Framework.MoneyTypes, integer>|nil
---@field getMoney fun(self: atoma_utils.Server.Modules.Framework, playerId: integer, moneyType: atoma_utils.Server.Modules.Framework.MoneyTypes, ): integer|nil
---@field addMoney fun(self: atoma_utils.Server.Modules.Framework, playerId: integer, amount: integer, moneyType?: atoma_utils.Server.Modules.Framework.MoneyTypes, ): boolean moneyType defaults to "bank"
---@field removeMoney fun(self: atoma_utils.Server.Modules.Framework, playerId: integer, amount: integer, moneyType?: atoma_utils.Server.Modules.Framework.MoneyTypes, ): boolean moneyType defaults to "bank"
---@field hasJob fun(self: atoma_utils.Server.Modules.Framework, playerId: integer, job: string|string[], grades?: table<integer, true>, onDutyOnly: boolean, ): boolean
---@field getJobs fun(self: atoma_utils.Server.Modules.Framework): table<string, atoma_utils.Server.Modules.Framework.GetJobs.Return>
---@field hasGang fun(self: atoma_utils.Server.Modules.Framework, playerId: integer, gang: string|string[], ranks?: table<integer, true>): boolean
---@field getGangs fun(self: atoma_utils.Server.Modules.Framework): table<string, atoma_utils.Server.Modules.Framework.GetJobs.Return>
---@field getResourceName fun(self: atoma_utils.Server.Modules.Framework): string|nil resource the adapter calls into, nil when it cannot be named
---@field isReady fun(self: atoma_utils.Server.Modules.Framework): boolean whether that resource has started
---@field waitUntilReady fun(self: atoma_utils.Server.Modules.Framework, timeoutMs?: integer): boolean blocks until it has, false on timeout
---@field doesRequiredJobsExist fun(self: atoma_utils.Server.Modules.Framework, requiredJobs: table<string, atoma_utils.Server.Modules.Framework.DoesRequiredJobsExist.Args.Job>, needed: integer): boolean
---@field setOnPlayerLoaded fun(self: atoma_utils.Server.Modules.Framework, onPlayerLoaded: fun(playerId: integer, ) )
---@field setOnPlayerUnLoaded fun(self: atoma_utils.Server.Modules.Framework, onPlayerUnLoaded: fun(playerId: integer, ) )
---@field setOnMoneyChange fun(self: atoma_utils.Server.Modules.Framework, onMoneyChange: atoma_utils.Server.Modules.Framework.OnMoneyChange )
---@field characterSchema fun(self: atoma_utils.Server.Modules.Framework): atoma_utils.Server.Modules.Framework.CharacterSchema|nil
---@field vehicleSchema fun(self: atoma_utils.Server.Modules.Framework): atoma_utils.Server.Modules.Framework.VehicleSchema|nil

---@class atoma_utils.Server.Modules.Framework.GetPlayers.Return
---@field PlayerData atoma_utils.Server.Modules.Framework.GetPlayers.Return.PlayerData
---@

---@class atoma_utils.Server.Modules.Framework.GetPlayers.Return.PlayerData
---@field source integer
---@field citizenId string
---@field charinfo atoma_utils.Server.Modules.Framework.GetPlayers.Return.PlayerData.CharInfo
---@field job atoma_utils.Server.Modules.Framework.GetPlayers.Return.PlayerData.Job

---@class atoma_utils.Server.Modules.Framework.GetPlayers.Return.PlayerData.CharInfo
---@field firstname string
---@field lastname string

---@class atoma_utils.Server.Modules.Framework.GetPlayers.Return.PlayerData.Job
---@field name string
---@field label string
---@field grade atoma_utils.Server.Modules.Framework.GetPlayers.Return.PlayerData.Job.Grade
---@field onduty boolean

---@class atoma_utils.Server.Modules.Framework.GetPlayers.Return.PlayerData.Job.Grade
---@field level integer
---@

---@class atoma_utils.Server.Modules.Framework.GetJobs.Return
---@field label string
---@field type? string
---@field grades? table grade definitions as the framework keeps them, keyed by level (string or number); nil when it has none
---@

---[[
---     Currency kinds normalized across frameworks
---     getMoneys only returns the kinds the framework actually holds, so read with `or 0`
---]]
---@alias atoma_utils.Server.Modules.Framework.MoneyTypes "cash" | "bank" | "black_money" | "crypto"

---[[
---     One money movement, normalized across frameworks
---     amount is always positive, the direction is carried by isRemove.
---     reason is whatever the calling resource passed, so it doubles as the
---     faucet / sink label an economy tracker groups by.
---]]
---@class atoma_utils.Server.Modules.Framework.MoneyChange
---@field source integer
---@field moneyType atoma_utils.Server.Modules.Framework.MoneyTypes
---@field amount integer
---@field isRemove boolean
---@field reason string

---@alias atoma_utils.Server.Modules.Framework.OnMoneyChange fun(change: atoma_utils.Server.Modules.Framework.MoneyChange)

---@class atoma_utils.Server.Modules.Inventory
---@field items fun(self: atoma_utils.Server.Modules.Inventory, name?: string): atoma_utils.Server.Modules.Inventory.Items.Return|nil
---@field getInventory fun(self: atoma_utils.Server.Modules.Inventory, inv: integer|string, ): atoma_utils.Server.Modules.Inventory.GetInventory.Return|false
---@field getInventoryItems fun(self: atoma_utils.Server.Modules.Inventory, inv: integer|string, ): table<integer, { name: string, count: integer, slot?: integer, metadata?: table, }>
---@field openInventory fun(self: atoma_utils.Server.Modules.Inventory, playerId: integer, inv: integer|string, ): boolean
---@field openPlayerInventory fun(self: atoma_utils.Server.Modules.Inventory, playerId: integer, targetId: integer, ): boolean opens targetId's player inventory on playerId's screen, bypassing the inventory's own police / steal gate
---@field getItem fun(self: atoma_utils.Server.Modules.Inventory, inv: integer|string, item: string|string[], metaData?: string|table, ): atoma_utils.Server.Modules.Inventory.GetItem.Return|atoma_utils.Server.Modules.Inventory.GetItem.Return[]
---@field getItemCount fun(self: atoma_utils.Server.Modules.Inventory, playerId: integer, item: string, ):integer
---@field addItem fun(self: atoma_utils.Server.Modules.Inventory, inv: integer|string, item: string|string[], amount: integer, metaData?: string|table, slot?: integer, cb?: fun(success: boolean, response?: string) ): boolean, string?
---@field removeItem fun(self: atoma_utils.Server.Modules.Inventory, inv: integer|string|table, item: string, amount: integer, metaData?: string|table, slot?: integer, ): boolean, string?
---@field canCarryItem fun(self: atoma_utils.Server.Modules.Inventory, inv: integer|string|table, item: atoma_utils.Server.Modules.Inventory.CanCarryItem.Args.Item|atoma_utils.Server.Modules.Inventory.CanCarryItem.Args.Item[], ): boolean
---@field registerStash fun(self: atoma_utils.Server.Modules.Inventory, id: integer|string, label: string, slots: integer, maxWeight: integer, owner?: string|boolean, groups?: { [string]: integer, }[], coords?: vector3|vector3[] ): boolean
---@field createTemporaryStash fun(self: atoma_utils.Server.Modules.Inventory, properties: atoma_utils.Server.Modules.Inventory.CreateTemporaryStash.Args.Properties, ): string
---@field clearInventory fun(self: atoma_utils.Server.Modules.Inventory, id: integer|string, keep?: string|string[] )
---@field stashSchema fun(self: atoma_utils.Server.Modules.Inventory): atoma_utils.Server.Modules.Inventory.StashSchema|nil
---@field imageSource fun(self: atoma_utils.Server.Modules.Inventory): atoma_utils.Server.Modules.Inventory.ImageSource|nil
---@field itemImages fun(self: atoma_utils.Server.Modules.Inventory): table<string, string>
---@field onUsedItem fun(self: atoma_utils.Server.Modules.Inventory, item: string, onUsedItem: atoma_utils.Server.Modules.Inventory.OnUsedItem, ): boolean

---[[
---     One item use, normalized across inventories
---     metaData is nil when the item carries none.
---]]
---@class atoma_utils.Server.Modules.Inventory.UsedItem
---@field source integer
---@field name string
---@field slot? integer
---@field metaData? table

---@alias atoma_utils.Server.Modules.Inventory.OnUsedItem fun(usedItem: atoma_utils.Server.Modules.Inventory.UsedItem)

---@class atoma_utils.Server.Modules.Inventory.ImageSource
---@field resource string
---@field dir string

---@class atoma_utils.Server.Modules.Framework.CharacterSchema
---@field table string
---@field citizenIdColumn string
---@field inventoryColumn? string nil when the inventory resource owns the storage
---@field countKey? string key holding the quantity in each item of inventoryColumn, "count" when nil
---@field moneyColumn? string JSON column holding the balances, nil when the framework keeps none
---@field moneyKeys? table<string, atoma_utils.Server.Modules.Framework.MoneyTypes> key inside moneyColumn = money kind
---@field lastLoginColumn? string nil counts every row
---@field nameColumns? string[] plain columns joined with a space
---@field nameJsonColumn? string one JSON column...
---@field nameJsonKeys? string[] ...and the keys to read out of it

---@class atoma_utils.Server.Modules.Framework.VehicleSchema
---@field table string
---@field citizenIdColumn string
---@field itemColumns string[] columns holding a JSON item array

---@class atoma_utils.Server.Modules.Inventory.StashSchema
---@field table string
---@field nameColumn string
---@field ownerColumn? string nil when the stash rows carry no owner
---@field dataColumn string
---@field updatedColumn? string
---@field countKey? string key holding the quantity in each item, "count" when nil

---@class atoma_utils.Server.Modules.Inventory.Items.Return
---@field name string
---@field label string
---@field weight number
---@field stack boolean

---@class atoma_utils.Server.Modules.Inventory.GetInventory.Return
---@field id string
---@field label string
---@field type string
---@field slots integer
---@field weight integer
---@field maxWeight number
---@field owner boolean
---@

---@class atoma_utils.Server.Modules.Inventory.GetItem.Return
---@field name string
---@field count integer
---@field weight number
---@field stack boolean

---@class atoma_utils.Server.Modules.Inventory.CanCarryItem.Args.Item
---@field name string
---@field amount integer

---@class atoma_utils.Server.Modules.Inventory.CreateTemporaryStash.Args.Properties
---@field label string
---@field slots integer
---@field maxWeight integer
---@field owner? integer|string|boolean
---@field groups? table<string, integer>
---@field coords? vector3
---@field items? { [number]: string, [number]: number, [number]?: table }[]

---@class atoma_utils.Server.Modules.Bank
---@field getAccount fun(self: atoma_utils.Server.Modules.Bank, society: string, ): atoma_utils.Server.Modules.Bank.GetAccount.Return

---@class atoma_utils.Server.Modules.Bank.GetAccount.Return
---@field money number

---@class atoma_utils.Server.Modules.Medical
---@field revive fun(self: atoma_utils.Server.Modules.Medical, playerId: integer, ): boolean
---@field kill fun(self: atoma_utils.Server.Modules.Medical, playerId: integer, ): boolean
---@field isLastStand fun(self: atoma_utils.Server.Modules.Medical, playerId: integer, ): boolean # first stage of the downed state, false on adapters without one
---@field isDead fun(self: atoma_utils.Server.Modules.Medical, playerId: integer, ): boolean

---@class atoma_utils.Server.Modules.Door
---@field getDoor fun(self: atoma_utils.Server.Modules.Door, doorId: integer|string, ): table doorId is the string Config.DoorList key on qb-doorlock
---@field getDoorFromName fun(self: atoma_utils.Server.Modules.Door, name: string, ): table
---@field getAllDoors fun(self: atoma_utils.Server.Modules.Door, ): table<integer, atoma_utils.Server.Modules.Door.GetAllDoors.Return>
---@field setDoorState fun(self: atoma_utils.Server.Modules.Door, doorId: integer|string, state: integer, ): boolean doorId is the string Config.DoorList key on qb-doorlock

---@class atoma_utils.Server.Modules.Door.GetAllDoors.Return
---@field id integer
---@field name string
---@field state integer
---@

---@class atoma_utils.Server.Modules.VehicleKeys
---@field hasKey fun(self: atoma_utils.Server.Modules.VehicleKeys, playerId: integer, vehicle: integer, ): boolean
---@field giveKey fun(self: atoma_utils.Server.Modules.VehicleKeys, playerId: integer, vehicle: integer, skipNotify?: boolean, ): boolean
---@field removeKey fun(self: atoma_utils.Server.Modules.VehicleKeys, playerId: integer, vehicle: integer, skipNotify?: boolean, ): boolean

---@class atoma_utils.Server.Modules.Dispatch
---@field call fun(self: atoma_utils.Server.Modules.Dispatch, config: atoma_utils.Server.modules.Dispatch.ConfigBuilder, ): boolean

---@class atoma_utils.Server.Modules.Notify
---@field trigger fun(self: atoma_utils.Server.Modules.Notify, playerId: integer, notifyType: "success" | "info" | "warning" | "error", titile: string, msg: string, duration?: integer, playSound: boolean, ): boolean

---@class atoma_utils.Server.Modules.Clothing
---@field giveClothing fun(self: atoma_utils.Server.Modules.Clothing, playerId: integer, fullCustomization?: boolean, ): boolean opens the clothing menu on the target player (tailor / dresser use case)
---@field saveOutfit fun(self: atoma_utils.Server.Modules.Clothing, citizenId: string, name: string, clothingData: table, ): boolean
---@field loadOutfit fun(self: atoma_utils.Server.Modules.Clothing, citizenId: string, name: string, ): table|nil
---@field getOutfits fun(self: atoma_utils.Server.Modules.Clothing, citizenId: string, ): string[]
---@field deleteOutfit fun(self: atoma_utils.Server.Modules.Clothing, citizenId: string, name: string, ): boolean

---@class atoma_utils.Server.Modules.Garage
---@field getGarages fun(self: atoma_utils.Server.Modules.Garage, ): table<string, atoma_utils.Server.Modules.Garage.GarageInfo> keyed by garage name
---@field getVehicles fun(self: atoma_utils.Server.Modules.Garage, citizenId: string, filter?: atoma_utils.Server.Modules.Garage.Filter, ): atoma_utils.Server.Modules.Garage.Vehicle[]
---@field getVehicle fun(self: atoma_utils.Server.Modules.Garage, id: string|integer, ): atoma_utils.Server.Modules.Garage.Vehicle|nil
---@field getVehicleByPlate fun(self: atoma_utils.Server.Modules.Garage, plate: string, ): atoma_utils.Server.Modules.Garage.Vehicle|nil
---@field isOwner fun(self: atoma_utils.Server.Modules.Garage, citizenId: string, plate: string, ): boolean
---@field addVehicle fun(self: atoma_utils.Server.Modules.Garage, citizenId: string, model: string, opts?: atoma_utils.Server.Modules.Garage.AddVehicle.Opts, ): string|integer|nil registers a vehicle into the player's stock without a live entity, returns its id
---@field removeVehicle fun(self: atoma_utils.Server.Modules.Garage, id: string|integer, ): boolean
---@field setOwner fun(self: atoma_utils.Server.Modules.Garage, id: string|integer, citizenId: string, ): boolean
---@field storeVehicle fun(self: atoma_utils.Server.Modules.Garage, playerId: integer, vehicle: integer, garage: string, opts?: atoma_utils.Server.Modules.Garage.StoreVehicle.Opts, ): boolean parks a live vehicle into garage on behalf of playerId and deletes the entity
---@field impoundVehicle fun(self: atoma_utils.Server.Modules.Garage, vehicle: integer, opts?: atoma_utils.Server.Modules.Garage.ImpoundVehicle.Opts, ): boolean moves a live vehicle into the impound lot and deletes the entity

---@class atoma_utils.Server.Modules.Garage.GarageInfo
---@field key string
---@field label string
---@field type "personal" | "shared" | "impound"
---@field coords vector3|nil

---@class atoma_utils.Server.Modules.Garage.Vehicle
---@field id string|integer rec: uid, qb / qbx: player_vehicles.id
---@field citizenId string|nil
---@field model string model name
---@field plate string
---@field garage string|nil
---@field state atoma_utils.Shared.Enum.GarageVehicleStates
---@field properties table|nil ox_lib vehicle properties

---@class atoma_utils.Server.Modules.Garage.Filter
---@field garage? string
---@field states? atoma_utils.Shared.Enum.GarageVehicleStates[]

---@class atoma_utils.Server.Modules.Garage.AddVehicle.Opts
---@field plate? string defaults to a generated plate
---@field garage? string defaults to the adapter's first personal garage (rec) or no garage (qb / qbx)
---@field properties? table ox_lib vehicle properties
---@field vehType? string rec only, defaults to "automobile"
---@field label? string rec only, shown in the menu instead of the model name

---@class atoma_utils.Server.Modules.Garage.StoreVehicle.Opts
---@field model? string required by rec, the server cannot reverse an entity's model hash back into a name
---@field properties? table ox_lib vehicle properties captured client side before the call
---@field vehType? string rec only, defaults to "automobile"

---@class atoma_utils.Server.Modules.Garage.ImpoundVehicle.Opts
---@field model? string required by rec
---@field garage? string defaults to the adapter's first impound garage (rec) or keeps the current garage (qb / qbx)
---@field reason? string
---@field fee? integer
---@field ownerCitizenId? string rec only, who may release it
---@field properties? table ox_lib vehicle properties captured client side before the call

---@class atoma_utils.Server.Modules.NameTag
---@field setTitle fun(self: atoma_utils.Server.Modules.NameTag, playerId: integer, title: string|nil, ): boolean nil removes the title
---@field getTitle fun(self: atoma_utils.Server.Modules.NameTag, playerId: integer, ): string|nil "" = no title, nil = not loaded
---@field getIsVisible fun(self: atoma_utils.Server.Modules.NameTag, playerId: integer, ): boolean the setting value, not whether the tag is on the screen
---@field setVisible fun(self: atoma_utils.Server.Modules.NameTag, playerId: integer, visible: boolean, ): boolean trusted call, skips allowActions and the cooldown
---@field getNameTag fun(self: atoma_utils.Server.Modules.NameTag, playerId: integer, ): atoma_utils.Server.Modules.NameTag.Info|nil copy of the tag info

---@class atoma_utils.Server.Modules.NameTag.Info
---@field playerId integer
---@field citizenId string
---@field firstName string
---@field lastName string
---@field orgFirstName? string
---@field orgLastName? string
---@field visible boolean
---@field displayJob boolean
---@field displayId boolean
---@field isBeginner boolean
---@field title string
---@field routingBucket integer

---[[
---     Locales
---]]

---@class atoma_utils.Locales
---@
