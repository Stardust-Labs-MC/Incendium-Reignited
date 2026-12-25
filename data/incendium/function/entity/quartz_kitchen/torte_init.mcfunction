# @s: torte

tag @s add in.checked
data merge entity @s {CustomName:{translate:"incendium.mob.quartz.torte.name",fallback:"Torte","color":"#8dd2e8"},CustomNameVisible:true}
team join in.kitchen @s


data modify entity @s equipment set value {feet:{id:leather_boots,count:1,components:{dyed_color:[1,1,1]}},legs:{id:leather_leggings,count:1,components:{dyed_color:[1,1,1]}},chest:{id:leather_chestplate,count:1,components:{dyed_color:[1,1,1],trim:{pattern:vex,material:netherite}}},head:{id:leather_helmet,count:1,components:{dyed_color:[1,1,1]}}}
execute if score %spawnitems_cake_batter in.config matches 0 run data modify entity @s equipment.mainhand set value {id:"minecraft:cake",count:1}
execute if score %spawnitems_cake_batter in.config matches 1 run loot replace entity @s weapon.mainhand loot incendium:item/weapon/cake_batter
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.0,mainhand:0.5,offhand:0.5,body:0.0,}


attribute @s minecraft:attack_damage base set 5
attribute @s minecraft:scale base set 1.2
attribute @s minecraft:max_health base set 30
attribute @s minecraft:armor base set 12
data modify entity @s Health set value 30

