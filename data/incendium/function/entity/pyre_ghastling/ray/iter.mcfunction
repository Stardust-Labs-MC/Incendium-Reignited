execute as @s[tag=!in.soul_flame,tag=!in.copper_flame] positioned ~-0.05 ~-0.05 ~-0.05 as @n[type=fireball,tag=!in.reflected,dx=0] if entity @s[dx=0] run return run function incendium:entity/pyre_ghastling/ray/hit
execute as @s[tag=in.soul_flame,tag=!in.copper_flame] positioned ~-0.05 ~-0.05 ~-0.05 as @n[type=fireball,tag=!in.reflected,dx=0] if entity @s[dx=0] run return run function incendium:entity/pyre_ghastling/ray/hit_soul
execute as @s[tag=!in.soul_flame,tag=in.copper_flame] positioned ~-0.05 ~-0.05 ~-0.05 as @n[type=fireball,tag=!in.reflected,dx=0] if entity @s[dx=0] run return run function incendium:entity/pyre_ghastling/ray/hit_copper
scoreboard players add #distance in.fire_laser 1

execute as @s[tag=!in.soul_flame,tag=!in.copper_flame] if predicate incendium:chance/50_percent run particle minecraft:flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
execute as @s[tag=in.soul_flame,tag=!in.copper_flame] if predicate incendium:chance/50_percent run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
execute as @s[tag=!in.soul_flame,tag=in.copper_flame] if predicate incendium:chance/50_percent run particle minecraft:copper_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]

execute if score #distance in.fire_laser matches ..250 positioned ^ ^ ^0.2 if block ~ ~ ~ #incendium:air rotated ~ ~ run function incendium:entity/pyre_ghastling/ray/iter