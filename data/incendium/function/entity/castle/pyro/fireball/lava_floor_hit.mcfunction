
damage @s 1.5 minecraft:hot_floor by @n[tag=in.pyro,distance=..25,type=minecraft:piglin_brute]

execute if score %pyrogriefing in.config matches 1 if predicate incendium:chance/10_percent run summon falling_block ~ ~1 ~ {NoGravity:1b,Tags:["in.fire_block"],Motion:[0.0,-1.0,0.0],BlockState:{id:"minecraft:fire"},Fire:100,Time:1,DropItem:0b}
