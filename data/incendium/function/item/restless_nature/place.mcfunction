
scoreboard players set $hit in.dummy 1

execute if block ~ ~ ~ netherrack if predicate incendium:location/air_above positioned ~ ~1 ~ run return run function incendium:item/restless_nature/place/netherack
execute if block ~ ~ ~ soul_sand if block ~ ~1 ~ #air positioned ~ ~1 ~ run return run function incendium:item/restless_nature/place/soul_sand
execute if block ~ ~ ~ crimson_nylium if predicate incendium:location/air_above positioned ~ ~1 ~ run return run function incendium:item/restless_nature/place/crimson_nylium
execute if block ~ ~ ~ warped_nylium if predicate incendium:location/air_above positioned ~ ~1 ~ run return run function incendium:item/restless_nature/place/warped_nylium
execute if block ~ ~ ~ warped_wart_block if predicate incendium:location/air_beneath positioned ~ ~-1 ~ run return run function incendium:item/restless_nature/place/warped_wart_block



execute positioned ~ ~1 ~ run function incendium:item/restless_nature/place/fail
