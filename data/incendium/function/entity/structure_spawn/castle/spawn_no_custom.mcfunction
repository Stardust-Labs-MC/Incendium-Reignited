# spawn the custom castle mobs at the marker

execute store result score @s in.random run random value 1..12

execute if score @s in.random matches 1..2 run summon minecraft:piglin_brute ~ ~ ~
execute if score @s in.random matches 3..10 run summon minecraft:piglin ~ ~ ~

scoreboard players reset @s in.random
execute as @n[type=#incendium:piglins,distance=..0.01] run function incendium:entity/structure_spawn/castle/spawn_no_custom_init

kill @s[type=marker]