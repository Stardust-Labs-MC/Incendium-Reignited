# visuals
execute store result score @s[predicate=incendium:tick/20] in.random run random value 1..30

# Pretty particle and sounds
particle minecraft:end_rod ~ ~0.25 ~ 3.2 3.2 3.2 0.02 5 normal @a[distance=..128]
particle minecraft:wax_off ~ ~0.25 ~ 3.2 3.2 3.2 0.15 5 normal @a[distance=..128]
execute if score @s[predicate=incendium:tick/20] in.random matches 1 run playsound block.vault.activate player @a[distance=..44] ~ ~ ~ 1.1 0.5
execute if score @s[predicate=incendium:tick/20] in.random matches 2 run playsound block.vault.insert_item player @a[distance=..44] ~ ~ ~ 1.1 0.5
execute if score @s[predicate=incendium:tick/20] in.random matches 3 run playsound block.trial_spawner.detect_player player @a[distance=..44] ~ ~ ~ 1.1 0.5

scoreboard players reset @s[predicate=incendium:tick/20] in.random