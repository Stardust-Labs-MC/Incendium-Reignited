scoreboard players set @s in.mob_tick 5000

tag @s add in.hovering_inferno_in_attack

tag @s add in.hovering_inferno_health_50

function incendium:inferno/boss/dash/begin_dash_to_pivot with entity @s data

scoreboard players reset @s in.mob_event_count

tag @s add in.hovering_inferno_disables_dash
