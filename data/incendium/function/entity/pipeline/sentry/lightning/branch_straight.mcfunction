execute positioned ^ ^ ^ as @a[distance=..1] if entity @s[predicate=incendium:player/gamemode_living] run tag @s add in.hit_tag
scoreboard players add #distance2 in.fire_laser 1
particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
particle minecraft:wax_off ~ ~ ~ 0.01 0.01 0.01 0.02 1 normal @a[distance=..128]
execute positioned ^ ^ ^0.2 unless block ~ ~ ~ #incendium:air run particle minecraft:dust{color:[0.0, 1.0, 1.0], scale:2.25} ~ ~ ~ 0 0 0 0.03 4 normal @a[distance=..128]
execute if predicate incendium:chance/0.07 if score #distance2 in.fire_laser matches 0..500 positioned ^ ^ ^0.2 rotated ~-15 ~ if block ~ ~ ~ #minecraft:air run function incendium:entity/pipeline/sentry/lightning/branch
execute if predicate incendium:chance/0.07 if score #distance2 in.fire_laser matches 0..500 positioned ^ ^ ^0.2 rotated ~15 ~ if block ~ ~ ~ #minecraft:air run function incendium:entity/pipeline/sentry/lightning/branch
execute if predicate incendium:chance/0.07 if score #distance2 in.fire_laser matches 0..500 positioned ^ ^ ^0.2 rotated ~ ~-15 if block ~ ~ ~ #minecraft:air run function incendium:entity/pipeline/sentry/lightning/branch
execute if predicate incendium:chance/0.07 if score #distance2 in.fire_laser matches 0..500 positioned ^ ^ ^0.2 rotated ~ ~15 if block ~ ~ ~ #minecraft:air run function incendium:entity/pipeline/sentry/lightning/branch
execute if predicate incendium:chance/95_percent if score #distance2 in.fire_laser matches ..500 positioned ^ ^ ^0.2 rotated ~ ~ if block ~ ~ ~ #minecraft:air run function incendium:entity/pipeline/sentry/lightning/branch_straight