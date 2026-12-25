# @s: entity hit by cake batter

execute store result score @s in.random run random value 1..10

# 20% to give hunger to target
execute if score @s in.random matches 1..2 run effect give @s minecraft:hunger 5 5
execute if score @s in.random matches 1..2 run playsound entity.sniffer.eat player @a[distance=..10] ~ ~ ~ 2 0.75

# 30% to give saturation to both target and user
execute if score @s in.random matches 3..5 on attacker run effect give @s minecraft:saturation 1 1 true
execute if score @s in.random matches 3..5 on attacker run playsound entity.generic.eat player @a[distance=..10] ~ ~ ~ 2 0.75
execute if score @s in.random matches 3..5 run effect give @s minecraft:saturation 1 1 true
execute if score @s in.random matches 3..5 run playsound entity.generic.eat player @a[distance=..10] ~ ~ ~ 2 0.75


scoreboard players reset @s in.random