
execute positioned ~-0.05 ~-0.05 ~-0.05 as @n[type=!#incendium:other,tag=!in.hit_tag,predicate=!incendium:player/creative_spectator,dx=0] positioned ~-0.85 ~-0.85 ~-0.85 if entity @s[dx=0] run tag @s add in.hit_tag

scoreboard players add #distance2 in.fire_laser 1

# particles
particle minecraft:end_rod ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
execute if predicate incendium:chance/25_percent run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
execute if predicate incendium:chance/25_percent run particle minecraft:wax_off ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]

# execute if block was hit
execute positioned ^ ^ ^0.2 unless block ~ ~ ~ #incendium:air positioned ^ ^ ^-0.3 run function incendium:item/ragnarok/shot/hit_block

execute if predicate incendium:chance/8_percent if score #distance2 in.fire_laser matches ..60 positioned ^ ^ ^0.2 rotated ~-20 ~ if block ~ ~ ~ #incendium:air run function incendium:item/ragnarok/shot/branch
execute if predicate incendium:chance/8_percent if score #distance2 in.fire_laser matches ..60 positioned ^ ^ ^0.2 rotated ~20 ~ if block ~ ~ ~ #incendium:air run function incendium:item/ragnarok/shot/branch
execute if predicate incendium:chance/8_percent if score #distance2 in.fire_laser matches ..60 positioned ^ ^ ^0.2 rotated ~ ~-20 if block ~ ~ ~ #incendium:air run function incendium:item/ragnarok/shot/branch
execute if predicate incendium:chance/8_percent if score #distance2 in.fire_laser matches ..60 positioned ^ ^ ^0.2 rotated ~ ~20 if block ~ ~ ~ #incendium:air run function incendium:item/ragnarok/shot/branch
execute if predicate incendium:chance/85_percent if score #distance2 in.fire_laser matches ..60 positioned ^ ^ ^0.2 rotated ~ ~ if block ~ ~ ~ #incendium:air run function incendium:item/ragnarok/shot/branch
