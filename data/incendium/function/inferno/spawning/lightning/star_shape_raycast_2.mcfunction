scoreboard players add $raycast_run_2 in.storage 2

particle end_rod ~ ~ ~ ^ ^ ^10000000000000 0.0000000000001 0 force @a[distance=..128]



execute if predicate incendium:chance/2_percent rotated ~ ~20 run function incendium:inferno/spawning/lightning/star_shape_raycast_2
execute if predicate incendium:chance/2_percent rotated ~ ~-20 run function incendium:inferno/spawning/lightning/star_shape_raycast_2

execute positioned ^ ^ ^.3 unless score $raycast_run_2 in.storage > $raycast_run_limit in.storage run function incendium:inferno/spawning/lightning/star_shape_raycast_2
