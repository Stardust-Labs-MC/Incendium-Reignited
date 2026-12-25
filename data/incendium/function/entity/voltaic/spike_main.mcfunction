


execute unless block ~ ~ ~ budding_amethyst run return run kill @s[type=marker]

execute positioned ~ ~1 ~ unless block ~ ~ ~ #lightning_rods at @n[type=silverfish,distance=..32] run function incendium:entity/voltaic/spike_lightning_silverfish
execute positioned ~ ~1 ~ if block ~ ~ ~ #lightning_rods at @n[type=silverfish,distance=..40] run function incendium:entity/voltaic/spike_lightning_silverfish_pro
execute if predicate incendium:location/air_above if predicate incendium:chance/40_percent run particle minecraft:end_rod ~ ~ ~ 0 0 0 0.2 4
execute if predicate incendium:location/air_above if predicate incendium:chance/40_percent run particle minecraft:wax_off ~ ~ ~ 0 0 0 25 4
execute if predicate incendium:location/air_above if predicate incendium:chance/1_percent unless entity @n[type=silverfish,distance=..32] run function incendium:entity/voltaic/spike_lightning



execute positioned ~ ~1 ~ if block ~ ~ ~ #lightning_rods if predicate incendium:location/air_above run function incendium:entity/voltaic/spike_lightning_rod
