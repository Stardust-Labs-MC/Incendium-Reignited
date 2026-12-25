# from: ../mob/init
# @s: alchemist

data modify entity @s CustomName set value {"translate":"incendium.mob.castle.alchemist.name","fallback":"Piglin Alchemist"}

data modify entity @s DeathLootTable set value 'incendium:entity/castle/alchemist'

data modify entity @s attributes set value [{base: 30.0d, id: "minecraft:follow_range"}, {base: 30.0d, id: "minecraft:max_health"}, {base: 3.0d, id: "minecraft:attack_damage"}, {base: 0.4d, id: "minecraft:movement_speed"}, {base: 0.0d, id: "minecraft:armor"}]
data modify entity @s Health set value 30
data modify entity @s PersistenceRequired set value true