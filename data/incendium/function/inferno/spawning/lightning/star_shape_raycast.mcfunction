scoreboard players add $raycast_run in.storage 1

particle end_rod ~ ~ ~ ^ ^ ^10000000000000 0.0000000000001 0 force @a[distance=..128]


#branch
execute if predicate incendium:chance/25_percent rotated ~-20 ~-20 run function incendium:inferno/spawning/lightning/star_shape_raycast_2
scoreboard players reset $raycast_run_2 in.storage

execute if predicate incendium:chance/25_percent rotated ~20 ~20 run function incendium:inferno/spawning/lightning/star_shape_raycast_2
scoreboard players reset $raycast_run_2 in.storage



execute positioned ^ ^ ^.5 unless score $raycast_run in.storage > $raycast_run_limit in.storage run function incendium:inferno/spawning/lightning/star_shape_raycast
