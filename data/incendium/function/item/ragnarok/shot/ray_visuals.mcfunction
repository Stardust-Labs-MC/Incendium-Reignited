
execute if score #rotate in.fire_laser matches 18.. run scoreboard players set #rotate in.fire_laser 0
scoreboard players add #rotate in.fire_laser 1

# main ray line
execute if score #distance in.fire_laser matches ..40 run particle minecraft:end_rod ~ ~ ~ 0.03 0.03 0.03 0.0 6 normal @a[distance=..128]
execute if score #distance in.fire_laser matches 41..66 run particle minecraft:end_rod ~ ~ ~ 0.08 0.08 0.08 0.0 8 normal @a[distance=..128]
execute if score #distance in.fire_laser matches 66.. run particle minecraft:end_rod ~ ~ ~ 0.15 0.15 0.15 0.0 8 normal @a[distance=..128]

execute if score #crytal in.fire_laser matches 1 run particle block{block_state:"amethyst_cluster"} ~ ~ ~ 0.15 0.15 0.15 0 4 normal @a[distance=..128]

# soul fire spiral
execute positioned ^ ^0.5 ^ if block ~ ~ ~ #incendium:air if score #rotate in.fire_laser matches 18 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
execute positioned ^ ^-0.5 ^ if block ~ ~ ~ #incendium:air if score #rotate in.fire_laser matches 18 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]

execute positioned ^0.175 ^0.325 ^ if block ~ ~ ~ #incendium:air if score #rotate in.fire_laser matches 15 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
execute positioned ^-0.175 ^-0.325 ^ if block ~ ~ ~ #incendium:air if score #rotate in.fire_laser matches 15 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]

execute positioned ^0.325 ^0.175 ^ if block ~ ~ ~ #incendium:air if score #rotate in.fire_laser matches 12 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
execute positioned ^-0.325 ^-0.175 ^ if block ~ ~ ~ #incendium:air if score #rotate in.fire_laser matches 12 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]

execute positioned ^0.5 ^ ^ if block ~ ~ ~ #incendium:air if score #rotate in.fire_laser matches 9 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
execute positioned ^-0.5 ^ ^ if block ~ ~ ~ #incendium:air if score #rotate in.fire_laser matches 9 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]

execute positioned ^0.325 ^-0.175 ^ if block ~ ~ ~ #incendium:air if score #rotate in.fire_laser matches 6 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
execute positioned ^-0.325 ^0.175 ^ if block ~ ~ ~ #incendium:air if score #rotate in.fire_laser matches 6 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]

execute positioned ^0.175 ^-0.325 ^ if block ~ ~ ~ #incendium:air if score #rotate in.fire_laser matches 3 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
execute positioned ^-0.175 ^0.325 ^ if block ~ ~ ~ #incendium:air if score #rotate in.fire_laser matches 3 run particle minecraft:soul_fire_flame ~ ~ ~ 0.01 0.01 0.01 0.0 1 normal @a[distance=..128]
