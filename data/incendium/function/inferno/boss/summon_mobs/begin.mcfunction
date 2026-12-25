#> from: incendium:inferno/boss/a_main_boss_events, incendium:inferno/boss/phase/mobs


scoreboard players set @s in.mob_tick 4000
function incendium:inferno/boss/summon_mobs/events

data modify entity @s Motion[1] set value 0.8

tag @s add in.hovering_inferno_in_attack

tag @s add in.hovering_inferno_disables_dash

tag @s add in.hovering_inferno_health_75