#regeneration and heart particles on nearby castle piglins
effect give @e[type=#incendium:piglins,tag=in.castle,distance=..12,predicate=!incendium:effect/regeneration] regeneration 4 0 false
execute if predicate incendium:chance/8_percent at @e[type=#incendium:piglins,tag=in.castle,distance=..12,predicate=incendium:effect/regeneration,predicate=!incendium:effect/invisibility] run particle heart ~ ~1 ~ 0.75 .5 0.75 .05 1 normal @a[distance=..128]
particle entity_effect{color:[1.000,0.388,1.000,1.00]} ~ ~1 ~ 3 1 3 1 1 normal @a[distance=..128]

