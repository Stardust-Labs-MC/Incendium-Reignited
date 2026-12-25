
#> from: incendium:inferno/boss/inferno_entity

# start value of timer "in.mob_tick" is set by macro $(distance)

scoreboard players add @s in.mob_tick 1

execute if predicate incendium:chance/50_percent run particle small_flame ~ ~.5 ~ 0 0 0 .05 1 force @a[distance=..128]

#strike ground
execute if score @s in.mob_tick matches 20.. unless block ~ ~-1 ~ #incendium:permeable align y positioned ~ ~.4 ~ run function incendium:inferno/boss/blaze_rod/strike

#reset rotation
execute if score @s in.mob_tick matches 5.. at @s run tp @s ^ ^ ^ ~ 0

#up once reached position
execute if score @s in.mob_tick matches 1..4 at @s run tp @s ~ ~.4 ~
execute if score @s in.mob_tick matches 5..8 at @s run tp @s ~ ~.2 ~
execute if score @s in.mob_tick matches 9..12 at @s run tp @s ~ ~.1 ~




###############
# WAITT!!!
# before going down, waits for nearby ones to be ready
execute if score @s in.mob_tick matches 19..20 if entity @n[distance=..32,type=item_display,tag=in.inferno_blaze_rod,scores={in.mob_tick=..18}] run scoreboard players set @s in.mob_tick 19


#down!! down!!

execute if score @s in.mob_tick matches 21.. at @s run particle trial_spawner_detection ~ ~ ~ 0 0 0 0 1 force @a[distance=..32]

execute if score @s in.mob_tick matches 21..22 at @s run tp @s ~ ~-.3 ~
execute if score @s in.mob_tick matches 23..24 at @s run tp @s ~ ~-.6 ~
execute if score @s in.mob_tick matches 25.. at @s run tp @s ~ ~-1 ~


#spiral movement
execute unless entity @s[tag=in.inferno_blaze_rod_forward] if score @s in.mob_tick matches ..18 run function incendium:inferno/boss/blaze_rod/movement_spiral

#forward movement
execute if entity @s[tag=in.inferno_blaze_rod_forward] if score @s in.mob_tick matches ..18 run function incendium:inferno/boss/blaze_rod/movement_forward


