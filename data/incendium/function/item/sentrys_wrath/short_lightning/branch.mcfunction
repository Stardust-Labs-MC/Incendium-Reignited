execute positioned ~-0.05 ~-0.05 ~-0.05 as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,dx=0] positioned ~-0.85 ~-0.85 ~-0.85 if entity @s[dx=0] run tag @s add in.hit_tag
scoreboard players add #distance2 in.fire_laser 1
particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]

execute if predicate incendium:chance/7.5_percent if score #distance2 in.fire_laser matches 0..125 positioned ^ ^ ^0.2 rotated ~-25 ~ run function incendium:item/sentrys_wrath/short_lightning/branch
execute if predicate incendium:chance/7.5_percent if score #distance2 in.fire_laser matches 0..125 positioned ^ ^ ^0.2 rotated ~25 ~ run function incendium:item/sentrys_wrath/short_lightning/branch
execute if predicate incendium:chance/7.5_percent if score #distance2 in.fire_laser matches 0..125 positioned ^ ^ ^0.2 rotated ~ ~-25 run function incendium:item/sentrys_wrath/short_lightning/branch
execute if predicate incendium:chance/7.5_percent if score #distance2 in.fire_laser matches 0..125 positioned ^ ^ ^0.2 rotated ~ ~25 run function incendium:item/sentrys_wrath/short_lightning/branch


execute if predicate incendium:chance/75_percent if score #distance2 in.fire_laser matches ..125 positioned ^ ^ ^0.2 rotated ~ ~ run function incendium:item/sentrys_wrath/short_lightning/branch