# from: ../mob/init
# @s: paratrooper

data modify entity @s CustomName set value {"translate":"incendium.mob.castle.paratrooper.name","fallback":"Piglin Paratrooper"}
data modify entity @s DeathLootTable set value "incendium:entity/castle/paratrooper"

data modify entity @s attributes set value [{id:"safe_fall_distance",base:50f},{id:"minecraft:gravity",base:0.07f},{base: 0.345d, id: "minecraft:movement_speed"}, {base: 48, id: "minecraft:follow_range"}, {base: 30, id: "minecraft:max_health"}, {base: 0.25d, id: "minecraft:attack_knockback"}]
data modify entity @s PersistenceRequired set value true
data modify entity @s Health set value 30

data modify entity @s data.home_x set from entity @s home_pos[0]
data modify entity @s data.home_y set from entity @s home_pos[1]
data modify entity @s data.home_z set from entity @s home_pos[2]
