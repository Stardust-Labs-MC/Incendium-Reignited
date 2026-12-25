execute as @n[type=minecraft:item,distance=..1] if items entity @s container.0 #incendium:soul_fire_items run item modify entity @s container.0 incendium:remove_one
playsound minecraft:particle.soul_escape neutral @a[distance=..20] ~ ~ ~ 1 0.7
tag @s add in.soul_flame
