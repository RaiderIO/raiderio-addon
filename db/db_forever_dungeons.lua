--
-- Forever's raids as the raiding databases list them: each partition of a raid tier is its own raid, identified by
-- its instance map. Kept by hand with Raider.IO's shared/gameConfig/wowforever/raids.ts.
--
local _, ns = ...

-- Raid listing in tooltip order
ns.RAIDS = {
    [1] = {
        ["id"] = 249,
        ["instance_map_id"] = 249,
        ["instance_map_ids"] = { 249 },
        ["lfd_activity_ids"] = {  },
        ["name"] = "Onyxia's Lair",
        ["shortName"] = "ONY",
        ["localizationKey"] = "FOREVER_ONY",
    },
    [2] = {
        ["id"] = 3052,
        ["instance_map_id"] = 3052,
        ["instance_map_ids"] = { 3052 },
        ["lfd_activity_ids"] = {  },
        ["name"] = "The Barrow Deeps",
        ["shortName"] = "BD",
        ["localizationKey"] = "FOREVER_BD",
    },
    [3] = {
        ["id"] = 2981,
        ["instance_map_id"] = 2981,
        ["instance_map_ids"] = { 2981 },
        ["lfd_activity_ids"] = {  },
        ["name"] = "Hyjal Summit",
        ["shortName"] = "HS",
        ["localizationKey"] = "FOREVER_HS",
    },
}
