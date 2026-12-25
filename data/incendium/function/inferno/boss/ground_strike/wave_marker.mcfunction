#> from: incendium:inferno/boss/inferno_entity


scoreboard players add @s in.mob_tick 1

execute positioned ~ ~.3 ~ run particle flame ~ ~ ~ ~ ~-1000000000000 ~ .00000000000015 0 force @a[distance=..128]
execute positioned ^ ^ ^-.7 positioned ~ ~.3 ~ run particle flame ~ ~ ~ ~ ~-1000000000000 ~ .00000000000015 0 force @a[distance=..128]
execute positioned ^ ^ ^-1.4 positioned ~ ~.3 ~ run particle flame ~ ~ ~ ~ ~-1000000000000 ~ .00000000000015 0 force @a[distance=..128]


execute if predicate incendium:chance/50_percent positioned ^.2 ^ ^ run particle dust_color_transition{from_color:[1.000,0.435,0.000],scale:1,to_color:[0.710,0.051,0.118]} ~ ~ ~ .2 .05 .2 1 1 force @a[distance=..128]

#damage
function incendium:inferno/boss/damage_math {current_attack_damage:16}
execute as @n[type=!#incendium:other,distance=..0.75,predicate=incendium:is/on_ground,predicate=!incendium:player/creative_spectator,tag=!in.hovering_inferno] run function incendium:inferno/boss/damage with storage incendium:temp temp
execute positioned ^ ^ ^-2 as @n[type=!#incendium:other,distance=..0.75,predicate=incendium:is/on_ground,predicate=!incendium:player/creative_spectator,tag=!in.hovering_inferno] run function incendium:inferno/boss/damage with storage incendium:temp temp



#gravity-ish
execute at @s if block ~ ~-1 ~ #incendium:permeable align y run tp @s ~ ~-1 ~
execute at @s unless block ~ ~ ~ #incendium:permeable align y run tp @s ~ ~1 ~

#teleport / move
execute at @s run tp @s ^ ^ ^.5

execute if score @s in.mob_tick matches 40.. run kill @s