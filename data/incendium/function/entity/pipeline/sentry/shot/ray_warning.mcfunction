# repats until if hits ground or distance limit

scoreboard players add #distance in.fire_laser 1

# dust trail
execute if score #distance in.fire_laser matches 10.. if predicate incendium:chance/75_percent run particle minecraft:dust_color_transition{from_color:[0.9,0,0],to_color:[0.6,0,0],scale:0.5} ~ ~ ~ 0.01 0.01 0.01 0.001 1 normal @a[distance=..128]



execute if score #distance in.fire_laser matches ..130 positioned ^ ^ ^0.15 if block ~ ~ ~ #incendium:air run return run function incendium:entity/pipeline/sentry/shot/ray_warning

