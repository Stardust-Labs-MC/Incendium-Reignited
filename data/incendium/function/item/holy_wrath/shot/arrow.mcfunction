# @s: holy wrath arrow

# count lifetime every loop
scoreboard players add @s in.lifetime 1

# after a while remove NoGravity from the arrow
data modify entity @s[type=#arrows,scores={in.lifetime=2..}] NoGravity set value 0b

# if in ground then explode
execute at @s if entity @s[nbt={inGround:1b}] run function incendium:item/holy_wrath/explode

# arrow trail
particle end_rod ~ ~ ~ 0 0 0 0 1 normal @a[distance=..128]

# loop until the attack ends
execute at @s run schedule function incendium:item/holy_wrath/shot/loop 4t append

