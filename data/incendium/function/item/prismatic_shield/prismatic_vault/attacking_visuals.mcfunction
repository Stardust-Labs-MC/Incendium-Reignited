
# audio visuals
execute store result score @s[predicate=incendium:tick/2] in.random run random value 1..6

execute if score @s in.prismatic matches ..14 if predicate incendium:tick/4 run particle wax_off ~ ~ ~ 0.0 0.0 0.0 1.5 3 normal @a[distance=..128]
execute if score @s in.prismatic matches 15.. positioned ^ ^ ^-1.2 run particle wax_off ~ ~ ~ 0.0 0.0 0.0 1 2 normal @a[distance=..128]
execute if score @s in.prismatic matches 15 run playsound block.beacon.deactivate player @a[distance=..15] ~ ~ ~ 2 2

execute if score @s[predicate=incendium:tick/2] in.random matches 1 run particle minecraft:instant_effect{color:[0.8,0.1,0.1]} ~ ~ ~ 0 0 0 1 1 normal @a[distance=..128]
execute if score @s[predicate=incendium:tick/2] in.random matches 2 run particle minecraft:instant_effect{color:[0.1,0.8,0.1]} ~ ~ ~ 0 0 0 1 1 normal @a[distance=..128]
execute if score @s[predicate=incendium:tick/2] in.random matches 3 run particle minecraft:instant_effect{color:[0.1,0.1,0.8]} ~ ~ ~ 0 0 0 1 1 normal @a[distance=..128]
execute if score @s[predicate=incendium:tick/2] in.random matches 4 run particle minecraft:instant_effect{color:[0.8,0.8,0.1]} ~ ~ ~ 0 0 0 1 1 normal @a[distance=..128]
execute if score @s[predicate=incendium:tick/2] in.random matches 5 run particle minecraft:instant_effect{color:[0.1,0.8,0.8]} ~ ~ ~ 0 0 0 1 1 normal @a[distance=..128]
execute if score @s[predicate=incendium:tick/2] in.random matches 6 run particle minecraft:instant_effect{color:[0.8,0.1,0.8]} ~ ~ ~ 0 0 0 1 1 normal @a[distance=..128]


execute if score @s[predicate=incendium:tick/2] in.prismatic matches ..10 run playsound block.beacon.ambient player @a[distance=..15] ~ ~ ~ 2 2

