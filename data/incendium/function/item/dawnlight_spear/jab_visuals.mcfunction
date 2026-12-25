


# visuals when jabbing
particle minecraft:instant_effect{color:[1,1,1]} ~ ~0.5 ~ 0 0 0 1 8 normal @a[distance=..128]

execute if predicate incendium:chance/50_percent run particle minecraft:instant_effect{color:[0.8,0.1,0.1],power:3} ~ ~0.5 ~ 0 0 0 2 3 normal @a[distance=..128]
execute if predicate incendium:chance/50_percent run particle minecraft:instant_effect{color:[0.1,0.8,0.1],power:3} ~ ~0.5 ~ 0 0 0 2 3 normal @a[distance=..128]
execute if predicate incendium:chance/50_percent run particle minecraft:instant_effect{color:[0.1,0.1,0.8],power:3} ~ ~0.5 ~ 0 0 0 2 3 normal @a[distance=..128]
execute if predicate incendium:chance/50_percent run particle minecraft:instant_effect{color:[0.8,0.8,0.1],power:3} ~ ~0.5 ~ 0 0 0 2 3 normal @a[distance=..128]
execute if predicate incendium:chance/50_percent run particle minecraft:instant_effect{color:[0.1,0.8,0.8],power:3} ~ ~0.5 ~ 0 0 0 2 3 normal @a[distance=..128]
execute if predicate incendium:chance/50_percent run particle minecraft:instant_effect{color:[0.8,0.1,0.8],power:3} ~ ~0.5 ~ 0 0 0 2 3 normal @a[distance=..128]
