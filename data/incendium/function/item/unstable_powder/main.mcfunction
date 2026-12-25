tag @s[tag=!in.unstable_powder] add in.unstable_powder


execute store result score @s in.random run random value 1..100

execute at @s if score @s in.random matches 1..25 run particle minecraft:wax_on ~ ~1 ~ .125 .125 .125 .02 1 normal @a[distance=..128]
execute at @s if score @s in.random matches 38..50 run particle minecraft:wax_off ~ ~1 ~ .125 .125 .125 .02 1 normal @a[distance=..128]

schedule function incendium:item/unstable_powder/loop 1t replace


