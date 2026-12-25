# @s: withered skeleton


tag @s add in.checked
team join in.withered @s

data modify entity @s CustomName set value {translate:"incendium.mob.withered.guard.name",fallback:"Withered Guard"}

data modify entity @s DeathLootTable set value 'incendium:entity/ruined_lab_withered_skeletons'
attribute @s movement_speed base set 0.24
attribute @s max_health base set 20
data modify entity @s Health set value 20

execute store result score @s in.random run random value 1..2

execute if score @s in.random matches 1 run data modify entity @s equipment set value {chest:{id:"netherite_chestplate",components:{trim:{pattern:"bolt",material:copper}}},legs:{id:"netherite_leggings",components:{trim:{pattern:"bolt",material:copper}}},feet:{id:"copper_boots",components:{trim:{pattern:"silence",material:netherite}}}}
execute if score @s in.random matches 2 run data modify entity @s equipment set value {chest:{id:"iron_chestplate",components:{trim:{pattern:"silence",material:netherite}}},legs:{id:"iron_leggings",components:{trim:{pattern:"silence",material:netherite}}},feet:{id:"netherite_boots",components:{trim:{pattern:"silence",material:iron}}}}


execute store result score @s in.random run random value 1..3
execute if score @s in.random matches 1 if score %spawnitems_piglin_slayer in.config matches 1 run loot replace entity @s weapon.mainhand loot incendium:item/weapon/piglin_slayer
execute if score @s in.random matches 1 if score %spawnitems_piglin_slayer in.config matches 0 run data modify entity @s equipment.mainhand set value {id:stone_sword}
execute if score @s in.random matches 2 run data modify entity @s equipment.mainhand set value {id:iron_sword}
execute if score @s in.random matches 3 run data modify entity @s equipment.mainhand set value {id:stone_sword}


scoreboard players reset @s in.random
data modify entity @s drop_chances.mainhand set value 0.1