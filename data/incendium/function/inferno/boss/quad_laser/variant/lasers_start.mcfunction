#> from: incendium:inferno/boss/quad_laser/events

scoreboard players set $raycast_run in.storage 0
scoreboard players set $raycast_run_limit in.storage 80


execute positioned ^8 ^ ^3 rotated ~160 ~ run function incendium:inferno/boss/quad_laser/variant/lasers_raycast

scoreboard players set $raycast_run in.storage 0
scoreboard players set $raycast_run_limit in.storage 64

execute positioned ^8 ^ ^3 rotated ~70 ~ run function incendium:inferno/boss/quad_laser/variant/lasers_raycast


execute if predicate incendium:chance/25_percent run particle flame ~ ~ ~ 0 0 0 .1 1 force @a[distance=..64]
execute if predicate incendium:chance/25_percent run particle large_smoke ~ ~ ~ 0 0 0 .05 1 normal @a[distance=..64]
