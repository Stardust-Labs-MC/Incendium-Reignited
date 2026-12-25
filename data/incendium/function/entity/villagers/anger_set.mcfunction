tag @s add in.angry
scoreboard players set @s in.idle 0
scoreboard players set @s in.timer 40

attribute @s follow_range base set 16
attribute @s attack_damage base set 1

playsound minecraft:entity.piglin.angry player @a[distance=..15] ~ ~ ~ 1 1.3
particle angry_villager ^ ^2.2 ^ 0.5 0.2 0.5 1 3 normal @a[distance=..128]
