# from: ./1s

attribute @s minecraft:follow_range base set 3
tag @s add in.blinded


execute as @a[distance=..25,predicate=incendium:holding/torch_of_lunacy,predicate=!incendium:player/creative_spectator] run advancement grant @s only incendium:infernal_dunes/blinded_blazes