scoreboard players add $distance in.fire_laser 1

execute positioned ~-0.05 ~-0.05 ~-0.05 as @e[type=#incendium:withersbane_targets,tag=!in.withersbane_curse,sort=nearest,dx=0] positioned ~-0.85 ~-0.85 ~-0.85 run function incendium:item/withersbane/ray/hit

execute store result score @s in.random run random value 1..100
execute if score @s in.random matches 1..90 run particle minecraft:end_rod ~ ~ ~ 0.06 0.06 0.06 0.007 1 normal @a[distance=..128]
execute if score @s in.random matches 91..100 run particle minecraft:wax_off ~ ~ ~ 0.06 0.06 0.06 0.007 1 normal @a[distance=..128]

execute if score $distance in.fire_laser matches ..160 if block ~ ~ ~ #incendium:air if entity @e[type=#incendium:withersbane_targets,tag=!in.withersbane_curse,distance=..20] positioned ^ ^ ^0.2 rotated ~ ~ run function incendium:item/withersbane/ray/iter
