execute positioned ~-0.05 ~-0.05 ~-0.05 as @n[type=!#incendium:other,dx=0,predicate=!incendium:player/creative_spectator] positioned ~-0.85 ~-0.85 ~-0.85 if entity @s[dx=0] run tag @s add in.hit_tag
scoreboard players add #distance in.fire_laser 1
execute store result score @s in.random run random value 1..100
execute if score @s in.random matches 1..50 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
execute if score @s in.random matches 51..70 run particle minecraft:wax_off ~ ~ ~ 0.01 0.01 0.01 0.02 1 normal @a[distance=..128]
execute if score #distance in.fire_laser matches ..80 if predicate incendium:chance/10_percent positioned ^ ^ ^0.2 rotated ~ ~ if block ~ ~ ~ #incendium:air run function incendium:entity/pipeline/sentry/lightning/branch

execute if score #distance in.fire_laser matches ..80 positioned ^ ^ ^0.2 rotated ~ ~ if block ~ ~ ~ #incendium:air run return run function incendium:entity/pipeline/sentry/lightning/ray
execute as @e[type=!#incendium:other,tag=in.hit_tag] at @s run function incendium:entity/pipeline/sentry/lightning/hit_entity