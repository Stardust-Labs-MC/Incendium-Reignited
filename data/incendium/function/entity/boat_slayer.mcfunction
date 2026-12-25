# slayer of boats

tag @s add in.vehicle_stuck

execute on vehicle run damage @s 3 mob_attack by @n[type=!#incendium:other,tag=in.vehicle_stuck,distance=..8]

playsound minecraft:block.nether_wood_trapdoor.close block @a[distance=..32] ~ ~ ~ 2 .8
playsound minecraft:block.nether_wood.break block @a[distance=..32] ~ ~ ~ 2 .8

tag @s[tag=in.vehicle_stuck] remove in.vehicle_stuck