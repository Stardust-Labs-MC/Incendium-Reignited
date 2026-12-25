# @s: Skeleton Brother


tag @s add in.checked
data modify entity @s CustomName set value {translate:"incendium.mob.quartz.brother.name",fallback:"Skeleton Brother"}
team join in.kitchen @s

execute store result score @s in.random run random value 1..2
execute if score @s in.random matches 1 run data modify entity @s equipment set value {feet:{count:1b, id:"minecraft:iron_boots"}, legs:{count:1b, id:"minecraft:iron_leggings"}, chest:{count:1b, id:"minecraft:iron_chestplate"}, head:{count:1b, id:"minecraft:iron_helmet"}}
execute if score @s in.random matches 2 run data modify entity @s equipment set value {feet:{count:1b, id:"minecraft:chainmail_boots",components:{enchantments:{protection:1}}}, legs:{count:1b, id:"minecraft:chainmail_leggings",components:{enchantments:{protection:1}}}, chest:{count:1b, id:"minecraft:chainmail_chestplate",components:{enchantments:{protection:1}}}, head:{count:1b, id:"minecraft:chainmail_helmet",components:{enchantments:{protection:1}}}}

execute store result score @s in.random run random value 1..3
execute if score @s in.random matches 1 run data modify entity @s equipment.mainhand set value {count:1b, id:"minecraft:bow", components:{enchantments:{power:1}}}
execute if score @s in.random matches 2 run data modify entity @s equipment.mainhand set value {id:"stone_sword",count:1,components:{enchantments:{sharpness:1}}}
execute if score @s in.random matches 3 run data modify entity @s equipment.mainhand set value {id:"iron_spear",count:1}

attribute @s movement_speed base set 0.28 


data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.0,mainhand:0.0,offhand:0.0,body:0.0,}

scoreboard players reset @s in.random