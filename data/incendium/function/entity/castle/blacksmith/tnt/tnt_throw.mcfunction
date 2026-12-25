
execute if score %blacksmithgriefing in.config matches 0 run return fail

tag @s add in.tnt_thrown
tag @s remove in.panic_tnt

rotate @s ~ -90
swing @s offhand
data remove entity @s equipment.offhand

summon minecraft:tnt ~ ~1 ~ {Motion:[0,0.8,0],Tags:["in.blacksmith_tnt"],fuse: 140}
execute positioned ~ ~1 ~ run data modify entity @n[tag=in.blacksmith_tnt,distance=..1,type=tnt] owner set from entity @s UUID