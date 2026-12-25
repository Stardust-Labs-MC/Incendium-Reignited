

particle minecraft:flame ~ ~ ~ 0 0 0 0 4 normal @a[distance=..128]

# if hit lightning rod in storm cause lightning stike
execute positioned ^ ^ ^0.3 if predicate incendium:is/storm if block ~ ~ ~ #minecraft:lightning_rods run function incendium:entity/voltaic/spike_lightning


