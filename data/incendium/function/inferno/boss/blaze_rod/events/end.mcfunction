
scoreboard players set @s in.mob_tick 41

data modify entity @s NoAI set value 0b

tag @s remove hovering_inferno_reached_pivot
tag @s remove in.hovering_inferno_disables_dash
tag @s remove in.hovering_inferno_in_attack