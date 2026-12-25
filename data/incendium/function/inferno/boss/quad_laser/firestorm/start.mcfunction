
scoreboard players set #distance in.fire_laser 0
scoreboard players set #direction in.fire_laser 0
data modify storage incendium:temp temp set from entity @s data
data modify storage incendium:temp temp.direction set value 0
data modify storage incendium:temp temp.direction_mini set value 0
function incendium:inferno/boss/quad_laser/firestorm/iter

