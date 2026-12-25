# @s: Volatic Breezes

tag @s add in.checked
data modify entity @s CustomName set value {translate:"incendium.mob.voltaic.breeze.name",fallback:"Volatic Breeze"}
team join in.noname @s
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.00,mainhand:0.0,offhand:0.0,body:0.0,}


attribute @s scale base set 1.2

# set home pos
scoreboard players set @s in.radius_home 16
function incendium:entity/home_pos/get_home

# stationary (the one on the top platform of the vertical room)
execute if predicate {type:"minecraft:entity_properties",entity:"this",predicate:{location:{position:{y:{min:184,max:185}}}}} run attribute @s movement_speed base set 0