# @s: entity piglin brute scout


data modify entity @s CustomName set value {"translate":"incendium.mob.castle.scout.name","fallback":"Piglin Scout"}

data modify entity @s attributes set value [{base: 30, id: "minecraft:max_health"},{base:1.1, id:"attack_knockback"}]
data modify entity @s Health set value 30
data modify entity @s PersistenceRequired set value true
data modify entity @s DeathLootTable set value "incendium:entity/castle/scout"

execute store result score @s in.random run random value 1..10

execute if score %spawnitems_scouts_battle_helm in.config matches 1 if score @s in.random matches 1 run loot replace entity @s armor.head loot incendium:item/armor/scouts_battle_helm


scoreboard players reset @s in.random
