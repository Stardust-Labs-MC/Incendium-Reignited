
scoreboard players set #wrath in.fire_laser 1

tag @s add in.ragnarok_enhanced
scoreboard players set @s in.lifetime 25
particle minecraft:end_rod ~ ~ ~ 0 0 0 0.4 28 normal @a[distance=..128]
particle minecraft:wax_off ~ ~ ~ 0 0 0 40 28 normal @a[distance=..128]
particle minecraft:flash{color:[1,1,1,0]} ~ ~ ~ 0 0 0 10 1 normal @a[distance=..128]
rotate @s ~ ~
playsound item.mace.smash_air player @a[distance=..32] ~ ~ ~ 2 1.3 1