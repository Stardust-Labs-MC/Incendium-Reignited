execute positioned ~-0.05 ~-0.05 ~-0.05 as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,dx=0] positioned ~-0.85 ~-0.85 ~-0.85 if entity @s[dx=0] run tag @s add in.hit_tag
scoreboard players add #distance in.fire_laser 1

execute if predicate incendium:chance/50_percent run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]

execute if predicate incendium:chance/20_percent if score #distance in.fire_laser matches ..40 positioned ^ ^ ^0.2 rotated ~ ~ if block ~ ~ ~ #incendium:air run function incendium:item/sentrys_wrath/short_lightning/branch
execute if score #distance in.fire_laser matches ..40 positioned ^ ^ ^0.2 rotated ~ ~ run return run function incendium:item/sentrys_wrath/short_lightning/ray


execute if entity @s[tag=in.glowing] as @e[tag=in.hit_tag,type=!#incendium:other] run effect give @s glowing 10 0 true
execute as @e[tag=in.hit_tag,type=!#incendium:other] at @s run function incendium:item/sentrys_wrath/short_lightning/hit_entity