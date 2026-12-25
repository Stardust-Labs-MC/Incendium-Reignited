
scoreboard players set #distance in.fire_laser 0
scoreboard players set #direction in.fire_laser 0
data modify storage incendium:temp temp.direction set value 0
data modify storage incendium:temp temp.direction_mini set value 0
data modify storage incendium:temp temp.owner set from entity @s UUID

function incendium:item/firestorm/shot/iter


playsound minecraft:block.respawn_anchor.deplete player @a[distance=..32] ~ ~ ~ 2 0.85
playsound minecraft:entity.ghast.shoot player @a[distance=..16] ~ ~ ~ 0.35 0.65