execute as @n[type=minecraft:item,distance=..1] if items entity @s container.0 #incendium:copper_fire_items run item modify entity @s container.0 incendium:remove_one
playsound minecraft:block.candle.extinguish neutral @a[distance=..20] ~ ~ ~ 1 0.5
tag @s add in.copper_flame