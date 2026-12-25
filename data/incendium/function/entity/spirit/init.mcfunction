# from: entity/mobs/init
# @s: spirit

data modify entity @s CustomName set value {translate:"incendium.mob.misc.spirit.name",fallback:"Restless Spirit","color":"#329e83"}
data merge entity @s {equipment:{feet:{id:"minecraft:clock",count:1,components:{"minecraft:enchantments":{"incendium:technical/entity/spirit":1}}}}}
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.0,mainhand:0.0,offhand:0.0,body:0.0,}
team join in.noname @s

attribute @s movement_speed base set 1.1
attribute @s max_health base set 0.01
attribute @s burning_time base set 0
data modify entity @s Health set value 0.01
data modify entity @s Silent set value true
data modify entity @s PersistenceRequired set value true



function incendium:entity/spirit/random/asign

tag @s add in.checked
# set home pos
scoreboard players set @s in.radius_home 15
function incendium:entity/home_pos/get_home

data modify entity @s DeathLootTable set value 'incendium:entity/spirit'