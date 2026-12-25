
scoreboard players add @s in.storage 1
execute rotated ~5 0 run particle soul_fire_flame ~ ~ ~ ^ ^ ^10000000000000 0.00000000000002 0 normal @a[distance=..128]

execute unless score @s in.storage matches 36.. rotated ~10 ~ run function incendium:inferno/spawning/radial/loop
