# @s: archer

data modify entity @s CustomName set value {translate:"incendium.mob.castle.archer.name",fallback:"Piglin Archer"}
data modify entity @s DeathLootTable set value "incendium:entity/castle/archer"

data modify entity @s attributes set value [{base: 0.310, id: "minecraft:movement_speed"},{base: 35, id: "minecraft:max_health"},{base: 80, id: "minecraft:follow_range"}]
data modify entity @s PersistenceRequired set value true
data modify entity @s Health set value 35
data merge entity @s {Brain:{memories:{admiring_disabled:{value:1b,ttl:9999999L},universal_anger:{value:1b, ttl:9999999L}}}}