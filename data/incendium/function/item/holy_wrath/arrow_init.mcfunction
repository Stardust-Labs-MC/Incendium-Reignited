# from ./shot
# @s: arrow being shot by player


# audiovisuals 
playsound minecraft:block.enchantment_table.use player @a[distance=..30] ~ ~ ~ 2 0.75 0.25
playsound minecraft:block.enchantment_table.use player @a[distance=..30] ~ ~ ~ 2 1 0.25
playsound minecraft:block.enchantment_table.use player @a[distance=..30] ~ ~ ~ 2 1.25 0.25
playsound minecraft:block.enchantment_table.use player @a[distance=..30] ~ ~ ~ 2 1.5 0.25
playsound minecraft:block.enchantment_table.use player @a[distance=..30] ~ ~ ~ 2 1.75 0.25
playsound minecraft:block.enchantment_table.use player @a[distance=..30] ~ ~ ~ 2 2 0.25


# set arrow data
data merge entity @s[type=#arrows] {pickup:0b,PierceLevel:10b,damage:3.0d,crit:0b,life:1195}
# grab owner and store it in data.owner for later reference
execute on origin run execute as @s[tag=!in.UUID_checked] run function incendium:entity/uuid_tag/start
data modify entity @s data.owner_seg1 set from entity @s Owner[0]
data modify entity @s data.owner_seg2 set from entity @s Owner[1]
data modify entity @s data.owner_seg3 set from entity @s Owner[2]
data modify entity @s data.owner_seg4 set from entity @s Owner[3]

# modify arrow motion and set gravity to 0
execute store result entity @s[type=#arrows] Motion[0] double 0.001 run data get entity @s Motion[0] 410
execute store result entity @s[type=#arrows] Motion[1] double 0.001 run data get entity @s Motion[1] 410
execute store result entity @s[type=#arrows] Motion[2] double 0.001 run data get entity @s Motion[2] 410
data modify entity @s[type=#arrows] NoGravity set value 1b


# set tags
tag @s add in.checked
tag @s add in.cluster
tag @s add in.air_toggle

# run arrow loop
function incendium:item/holy_wrath/shot/arrow
