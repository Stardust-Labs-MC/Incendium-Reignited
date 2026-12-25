# @s: pyro

data modify entity @s CustomName set value {translate:"incendium.mob.castle.pyro.name",fallback:"Piglin Pyromancer"}
data modify entity @s DeathLootTable set value "incendium:entity/castle/pyro"

data modify entity @s attributes set value [{base: 40.0d, id: "minecraft:max_health"}, {base: 0.3d, id: "minecraft:movement_speed"},{base: 25, id: "minecraft:follow_range"},{base: 5, id: "minecraft:explosion_knockback_resistance"}]
data modify entity @s Health set value 40
data modify entity @s PersistenceRequired set value true


data merge entity @s {Brain:{memories:{admiring_disabled:{value:1b,ttl:9999999L},universal_anger:{value:1b, ttl:9999999L}}}}