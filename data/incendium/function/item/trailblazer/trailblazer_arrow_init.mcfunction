

stopsound @a[distance=..16] player minecraft:entity.arrow.shoot
playsound minecraft:block.lava.pop player @a[distance=..16] ~ ~ ~ 1 1
scoreboard players set @s in.laser_time 0
execute run data modify entity @s NoGravity set value true
data modify entity @s PortalCooldown set value 999999999
data modify entity @s data.start_pos_x set from entity @s Pos[0]
data modify entity @s data.start_pos_y set from entity @s Pos[1]
data modify entity @s data.start_pos_z set from entity @s Pos[2]
