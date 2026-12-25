# @s: village lumberjack

tag @s add in.checked

execute store result score @s in.random run random value 1..2

data modify entity @s CustomName set value {translate:"incendium.mob.village.lumberjack.name",fallback:"Village Lumberjack"}
data modify entity @s DeathLootTable set value "incendium:entity/villagers/lumberjack"
execute if score @s in.random matches 1 run data modify entity @s equipment set value {feet:{count:1b, id:"minecraft:iron_boots",components:{enchantments:{"incendium:technical/entity/village_ai":1},enchantment_glint_override:false}}, chest:{count:1b, id:"minecraft:chainmail_chestplate"},mainhand:{count:1b, id:"minecraft:golden_axe"}}
execute if score @s in.random matches 2 run data modify entity @s equipment set value {legs:{count:1b, id:"minecraft:iron_leggings",components:{enchantments:{"incendium:technical/entity/village_ai":1},enchantment_glint_override:false}},mainhand:{count:1b, id:"minecraft:golden_axe"}}
data modify entity @s drop_chances.mainhand set value 0.4f

