#> from: this, incendium:inferno/boss/quad_laser/variant/lasers_start


scoreboard players add $raycast_run in.storage 1


particle electric_spark ~ ~-.8 ~ ^ ^ ^10000000000 .00000000002 0 force @a[distance=..128]
execute if predicate incendium:chance/20_percent run particle small_flame ~ ~ ~ ^ ^ ^10000000000 .00000000002 0 force @a[distance=..128]
execute if predicate incendium:chance/0.5_percent run particle trial_spawner_detection ~ ~ ~ ^ ^ ^10000000000 .00000000002 0 normal @a[distance=..32]
execute if predicate incendium:chance/85_percent run particle dust_color_transition{from_color:[1.000,0.000,0.169],to_color:[0.835,0.020,1.000],scale:1} ~ ~-1.5 ~ 0 .3 0 1 8 force @a[distance=..32]

execute positioned ~ ~-1.5 ~ as @n[dy=1.5,distance=..2,type=!#incendium:other,predicate=!incendium:player/creative_spectator,tag=!in.hovering_inferno] at @s run function incendium:inferno/boss/quad_laser/lasers_raycast_hit


execute rotated ~4 ~ positioned ^ ^ ^.5 unless score $raycast_run in.storage >= $raycast_run_limit in.storage run function incendium:inferno/boss/quad_laser/variant/lasers_raycast