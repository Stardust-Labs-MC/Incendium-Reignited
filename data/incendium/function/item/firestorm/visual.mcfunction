# @s: visuals and ammo display while holding firestorm


execute if score @s in.shots matches 1 run particle small_flame ~ ~ ~ 1.5 1.5 1.5 0.3 1 normal @a[distance=..128]
execute if score @s in.shots matches 2 run particle small_flame ~ ~ ~ 1.5 1.5 1.5 0.3 2 normal @a[distance=..128]
execute if score @s in.shots matches 3 run particle small_flame ~ ~ ~ 1.5 1.5 1.5 0.3 3 normal @a[distance=..128]
execute if score @s in.shots matches 4 run particle small_flame ~ ~ ~ 1.5 1.5 1.5 0.3 3 normal @a[distance=..128]
execute if score @s in.shots matches 5 run particle flame ~ ~ ~ 1.5 1.5 1.5 0.3 3 normal @a[distance=..128]
execute if score @s in.shots matches 1.. run playsound block.campfire.crackle player @a[distance=..16] ~ ~ ~ 1 1


