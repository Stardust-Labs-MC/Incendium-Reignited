# @s: blacksmith

data modify entity @s CustomName set value {translate:"incendium.mob.castle.blacksmith.name",fallback:"Piglin Blacksmith"}
data modify entity @s DeathLootTable set value "incendium:entity/castle/blacksmith"

data modify entity @s attributes set value [{base: 4.0d, id: "minecraft:attack_damage"}, {base: 0.285d, id: "minecraft:movement_speed"}, {base: 40, id: "minecraft:max_health"}, {base: 6, id: "safe_fall_distance"}]
data modify entity @s Health set value 40

