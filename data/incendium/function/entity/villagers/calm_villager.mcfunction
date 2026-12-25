

tag @s remove in.angry
scoreboard players reset @s in.timer
execute as @e[tag=in.village_piglin,team=in.village,distance=..25,tag=in.angry,type=piglin] run scoreboard players remove @s in.timer 10

playsound minecraft:entity.piglin.celebrate player @a[distance=..15] ~ ~ ~ 2 1.2
particle happy_villager ~ ~ ~ 0.3 1 0.3 0 15 normal @a[distance=..128]

attribute @s follow_range base set 0
attribute @s attack_damage base set -100

