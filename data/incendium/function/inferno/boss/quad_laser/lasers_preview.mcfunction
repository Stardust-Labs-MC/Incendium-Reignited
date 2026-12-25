#> from: this, incendium:inferno/boss/quad_laser/lasers_preview_start

#electric spark raycast
#telegraphs the fire lasers

#: from 
#inferno\boss\quad_laser\lasers_preview_start.mcfunction

scoreboard players add $raycast_run in.storage 1


particle electric_spark ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]
execute positioned ^ ^ ^-.25 run particle electric_spark ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]

execute positioned ^ ^ ^.5 unless score $raycast_run in.storage >= $raycast_run_limit in.storage run function incendium:inferno/boss/quad_laser/lasers_preview