# @s: village guard

tag @s add in.checked

execute store result score @s in.random run random value 1..3

data modify entity @s CustomName set value {translate:"incendium.mob.village.guard.name",fallback:"Village Guard"}
data modify entity @s DeathLootTable set value "incendium:entity/villagers/guard"
data modify entity @s equipment set value {feet:{count:1b, id:"minecraft:leather_boots",components:{enchantments:{"incendium:technical/entity/village_ai":1},enchantment_glint_override:false}}, legs:{count:1b, id:"minecraft:leather_leggings"}, chest:{count:1b, id:"minecraft:golden_chestplate"}, head:{count:1b, id:"minecraft:leather_helmet"}}
execute if score @s in.random matches 1 run data modify entity @s equipment.mainhand set value {count:1b, id:"minecraft:golden_sword", components:{damage:0}}
execute if score @s in.random matches 2 run data modify entity @s equipment.mainhand set value {count:1b, id:"minecraft:crossbow", components:{damage:0}}
execute if score @s in.random matches 3 run data modify entity @s equipment.mainhand set value {count:1b, id:"minecraft:golden_spear", components:{damage:0}}
data modify entity @s drop_chances.mainhand set value 0.4f
