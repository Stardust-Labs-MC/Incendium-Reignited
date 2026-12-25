#> from: incendium:inferno/boss/a_main

scoreboard players add @s in.mob_tick 1

particle soul_fire_flame ~ ~1 ~ 0 0 0 .1 2 force @a[distance=..64]
execute if score @s in.mob_tick matches 453007.. run particle soul ~ ~1 ~ 0 0 0 .1 12 normal @a[distance=..64]


execute if score @s in.mob_tick matches 453001 run playsound minecraft:block.trial_spawner.about_to_spawn_item hostile @a[distance=..32] ~ ~ ~ 2 1.2
execute if score @s in.mob_tick matches 453001 run playsound block.bell.resonate hostile @a[distance=..32] ~ ~ ~ .2 1.8 .2
execute if score @s in.mob_tick matches 453018 run function incendium:inferno/boss/lose/despawn