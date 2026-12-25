#> from: this, incendium:inferno/boss/quad_laser/variant/lasers_start


scoreboard players add $raycast_run in.storage 1


execute positioned ~ ~.5 ~ run particle wax_off ~ ~-1.5 ~ 0 .3 0 0 8 force @a[distance=..32]



execute rotated ~4 ~ positioned ^ ^ ^.5 unless score $raycast_run in.storage >= $raycast_run_limit in.storage run function incendium:inferno/boss/quad_laser/variant/lasers_preview