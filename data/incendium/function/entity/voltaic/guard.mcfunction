# @s: Volatic Guards

tag @s add in.checked
data modify entity @s CustomName set value {translate:"incendium.mob.voltaic.guard.name",fallback:"Volatic Guard"}
team join in.noname @s
data modify entity @s equipment set value {chest:{id:"netherite_chestplate",count:1,components:{"minecraft:trim":{pattern:"minecraft:silence",material:"minecraft:amethyst"},enchantments:{"minecraft:protection":1}}},legs:{id:"iron_leggings",count:1,components:{"minecraft:trim":{pattern:"minecraft:silence",material:"minecraft:amethyst"},enchantments:{"minecraft:protection":1}}},feet:{id:"iron_boots",count:1,components:{"minecraft:trim":{pattern:"minecraft:silence",material:"minecraft:amethyst"},enchantments:{"minecraft:protection":1}}}}
execute store result score @s in.random run random value 1..2
execute if score @s in.random matches 1 run data modify entity @s equipment.mainhand set value {id:"minecraft:iron_sword",count:1, components:{enchantments:{"minecraft:sharpness":1}}}
execute if score @s in.random matches 2 run data modify entity @s equipment.mainhand set value {id:"minecraft:iron_spear",count:1, components:{enchantments:{"minecraft:sharpness":1}}}

scoreboard players reset @s in.random
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.00,mainhand:0.0,offhand:0.0,body:0.0,}

attribute @s follow_range base set 24


# set home pos
scoreboard players set @s in.radius_home 16
function incendium:entity/home_pos/get_home
