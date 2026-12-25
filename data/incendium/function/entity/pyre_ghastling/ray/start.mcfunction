scoreboard players set #distance in.fire_laser 0
data modify storage incendium:temp temp.Ghast set from entity @s UUID
data remove storage incendium:temp temp.Owner
data modify storage incendium:temp temp.Owner set from entity @s data.owner
function incendium:entity/pyre_ghastling/ray/iter
