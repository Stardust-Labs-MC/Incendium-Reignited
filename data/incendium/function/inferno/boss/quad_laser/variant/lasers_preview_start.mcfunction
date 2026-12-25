#> from: incendium:inferno/boss/quad_laser/events

scoreboard players set $raycast_run in.storage 0
scoreboard players set $raycast_run_limit in.storage 80


execute positioned ^8 ^ ^3 rotated ~160 ~ run function incendium:inferno/boss/quad_laser/variant/lasers_preview

scoreboard players set $raycast_run in.storage 0
scoreboard players set $raycast_run_limit in.storage 64

execute positioned ^8 ^ ^3 rotated ~70 ~ run function incendium:inferno/boss/quad_laser/variant/lasers_preview
