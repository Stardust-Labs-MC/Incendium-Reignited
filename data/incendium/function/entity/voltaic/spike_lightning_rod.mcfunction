execute if predicate incendium:chance/80_percent run particle minecraft:end_rod ~ ~ ~ 0 0 0 0.2 7
execute if predicate incendium:chance/80_percent run particle minecraft:wax_off ~ ~ ~ 0 0 0 25 7
execute positioned ~ ~-1 ~ if entity @n[type=silverfish,distance=..40] run return fail
execute if predicate incendium:chance/4_percent run function incendium:entity/voltaic/spike_lightning_pro