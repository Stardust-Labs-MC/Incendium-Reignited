#> from: incendium:inferno/boss/inferno_entity
scoreboard players add @s in.mob_tick 1

##
#particles

particle trial_spawner_detection ~ ~.4 ~ .2 .6 .2 .02 3 normal @a[distance=..64] 
particle flame ~ ~.2 ~ .5 .2 .5 .02 5 force @a[distance=..64] 
particle large_smoke ~ ~ ~ .2 .1 .2 .02 3 force @a[distance=..32]

execute if predicate incendium:chance/33_percent positioned ^-.2 ^ ^ run particle flame ~ ~ ~ ~ ~100000000000 ~ .000000000001 0 force @a[distance=..64] 
execute if predicate incendium:chance/33_percent positioned ^ ^ ^ run particle flame ~ ~ ~ ~ ~100000000000 ~ .0000000000015 0 force @a[distance=..64] 
execute if predicate incendium:chance/33_percent positioned ^.2 ^ ^ run particle flame ~ ~ ~ ~ ~100000000000 ~ .000000000001 0 force @a[distance=..64] 

###
#functions



execute positioned ~ ~-.5 ~ if entity @n[distance=..1.8,type=!#incendium:other,predicate=!incendium:player/creative_spectator,tag=!in.hovering_inferno] run function incendium:inferno/boss/fire_bomb/explode



#gravity-ish
execute at @s if block ~ ~-.5 ~ #incendium:permeable run tp @s ~ ~-.5 ~

#if inside block // count
execute at @s unless block ~ ~ ~ #incendium:permeable align y run tp @s ~ ~1 ~
execute at @s unless block ~ ~ ~ #incendium:permeable run scoreboard players add @s in.mob_event_count 1

#if basically hit wall
execute if score @s in.mob_event_count matches 7.. run function incendium:inferno/boss/fire_bomb/explode

execute at @s if score @s in.mob_tick matches 45.. run function incendium:inferno/boss/fire_bomb/explode

execute at @s run tp @s ^ ^ ^.5
