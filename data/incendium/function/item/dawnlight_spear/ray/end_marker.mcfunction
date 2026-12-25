

# use the marker to grab the pos then death
data modify storage incendium:temp temp.pos.x set from entity @s Pos[0]
data modify storage incendium:temp temp.pos.y set from entity @s Pos[1]
data modify storage incendium:temp temp.pos.z set from entity @s Pos[2]

kill @s