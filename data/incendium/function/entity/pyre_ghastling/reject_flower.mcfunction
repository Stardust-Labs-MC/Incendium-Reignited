# deny and burn the magic flower powers



data modify entity @s AgeLocked set value false
function incendium:entity/pyre_ghastling/reset_age

playsound minecraft:entity.generic.burn neutral @a[distance=..15] ~ ~ ~ 1.5 0.8
particle minecraft:lava ^ ^ ^0.1 0 0 0 0.3 15 normal @a[distance=..128]