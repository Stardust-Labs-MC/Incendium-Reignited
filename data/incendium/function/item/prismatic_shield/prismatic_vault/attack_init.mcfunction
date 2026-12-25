

# audiovisuals
playsound minecraft:entity.evoker.cast_spell player @a[distance=..16] ~ ~ ~ 1 0.75 0.5

tag @s add in.checked
tag @s add in.attacking
data modify entity @s view_range set value 1
data modify entity @s data.pos set from storage incendium:temp temp.pos
data modify entity @s data.owner_seg1 set from storage incendium:temp temp.UUID[0]
data modify entity @s data.owner_seg2 set from storage incendium:temp temp.UUID[1]
data modify entity @s data.owner_seg3 set from storage incendium:temp temp.UUID[2]
data modify entity @s data.owner_seg4 set from storage incendium:temp temp.UUID[3]
data modify entity @s teleport_duration set value 6
data modify entity @s interpolation_duration set value 3
data modify entity @s item_display set value "fixed"
data modify entity @s transformation.right_rotation set value [1f,2.41f,0f,0f]
execute at @s run tp ^ ^0.4 ^0.4


# begin function loop on the projectile using the prismatica loop
function incendium:item/prismatic_shield/prismatic_vault/main

