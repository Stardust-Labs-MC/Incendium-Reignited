#> from: incendium:inferno/boss/phase/1b

scoreboard players set @s in.mob_event_count 0
scoreboard players set @s in.mob_tick 2000


execute if predicate incendium:chance/50_percent run data modify entity @s Motion[1] set value 0.5


tag @s add in.hovering_inferno_in_attack
tag @s add in.hovering_inferno_in_firework_line