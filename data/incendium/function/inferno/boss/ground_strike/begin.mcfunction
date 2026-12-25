#> from: incendium:inferno/boss/a_main_boss_events, incendium:inferno/boss/clock_second

scoreboard players set @s in.mob_event_count 0
scoreboard players set @s in.mob_tick 3000


tag @s add in.hovering_inferno_in_attack
tag @s add in.hovering_inferno_disables_dash

playsound minecraft:entity.phantom.flap hostile @a[distance=..32] ~ ~ ~ 2 1.7
playsound minecraft:entity.phantom.flap hostile @a[distance=..32] ~ ~ ~ 2 .5
playsound minecraft:entity.phantom.flap hostile @a[distance=..32] ~ ~ ~ 2 1.2

playsound minecraft:entity.breeze.charge hostile @a[distance=..32] ~ ~ ~ 2 1



playsound entity.blaze.ambient hostile @a[distance=..64] ~ ~ ~ 1 1.1


function incendium:inferno/boss/ground_strike/events with entity @s data
