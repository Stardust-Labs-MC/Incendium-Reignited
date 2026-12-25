
scoreboard players add @s in.mob_tick 1

execute if predicate incendium:chance/25_percent run particle electric_spark ~ ~ ~ .3 .3 .3 .1 2 force @a[distance=..16]

execute if score @s in.mob_tick matches 600.. run kill @s