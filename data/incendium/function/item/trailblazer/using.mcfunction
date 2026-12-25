# from: player/main
# @s: player using trailblazer


execute unless score @s in.trailblazer matches 20.. run scoreboard players add @s in.trailblazer 1


# particles
execute if entity @s[scores={in.trailblazer=19}] run playsound minecraft:block.respawn_anchor.charge master @a[distance=..16] ~ ~ ~ 1 0.65

# effects
execute store result score @s in.random run random value 1..100

execute if entity @s[scores={in.trailblazer=19..,in.random=1..8}] run playsound block.fire.ambient player @a[distance=..8] ~ ~ ~ 2 0.5
execute if entity @s[scores={in.trailblazer=19..,in.random=1..40}] anchored eyes run particle minecraft:small_flame ^ ^ ^0.2 1 1 1 0.2 2 force @a[distance=..128]
execute if entity @s[scores={in.trailblazer=19..,in.random=41..80}] anchored eyes run particle minecraft:trial_spawner_detection ^ ^ ^0.2 1 1 1 0.1 2 force @a[distance=..128]

scoreboard players reset @s in.random
advancement revoke @s only incendium:technical/using/trailblazer using
