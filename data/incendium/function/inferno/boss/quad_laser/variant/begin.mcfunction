#> from: incendium:inferno/boss/quad_laser/events

## ! CURRENTLY UNIMPLEMENTED experimental variant attack

scoreboard players set @s in.mob_tick 101

tag @s add in.hovering_inferno_in_attack

tag @s add in.hovering_inferno_in_quad_laser_variant
tag @s add in.hovering_inferno_in_quad_laser_variant_occured

function incendium:inferno/boss/dash/begin_dash_random

playsound minecraft:event.mob_effect.trial_omen hostile @a[distance=..128] ~ ~ ~ 111 1.2
playsound block.bell.resonate hostile @a[distance=..128] ~ ~ ~ 2 .8

