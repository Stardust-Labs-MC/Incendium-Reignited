

execute if score %pyrogriefing in.config matches 1 run summon falling_block ~ ~1 ~ {NoGravity:1b,Tags:["in.fire_block"],Motion:[0.0,-1.0,0.0],BlockState:{id:"minecraft:fire"},Fire:100,Time:1,DropItem:0b}

damage @s 18 incendium:magic_fire by @n[tag=in.pyro_fireball_user,tag=in.pyro,distance=..30,type=piglin]
data merge entity @s {Fire:50s}