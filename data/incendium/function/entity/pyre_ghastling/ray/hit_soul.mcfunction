data modify entity @s Owner set from storage incendium:temp temp.Ghast
tag @s add in.reflected
tag @s add in.in_motion


function incendium:entity/pyre_ghastling/ray/fireball_motion
data modify entity @s Motion set from storage incendium:temp temp.Motion
data modify entity @s Owner set from storage incendium:temp temp.Owner

tag @s remove in.in_motion


playsound minecraft:entity.dragon_fireball.explode neutral @a[distance=..50] ~ ~ ~ 1 1.6
playsound minecraft:particle.soul_escape neutral @a[distance=..50] ~ ~ ~ 1.5 0.75
particle minecraft:soul_fire_flame ~ ~ ~ 0 0 0 0.7 140 normal @a[distance=..128]