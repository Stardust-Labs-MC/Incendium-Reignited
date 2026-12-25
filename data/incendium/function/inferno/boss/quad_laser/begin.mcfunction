
scoreboard players add @s in.mob_event_count 1

scoreboard players set @s in.mob_tick 100
tag @s add in.hovering_inferno_in_attack
tag @s add in.hovering_inferno_disables_dash
function incendium:inferno/boss/quad_laser/events with entity @s data

tag @s remove in.hovering_inferno_in_quad_laser_variant
tag @s remove in.hovering_inferno_in_quad_laser_variant_occured


#sound
playsound minecraft:event.mob_effect.trial_omen hostile @a[distance=..128] ~ ~ ~ 111 1.2


execute if score @s in.mob_exist_time matches 3.. if predicate incendium:chance/25_percent run function incendium:inferno/boss/dash/begin_dash_random with entity @s data