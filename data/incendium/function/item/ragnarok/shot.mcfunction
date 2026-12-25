
# if charge to low then fail
execute on origin if entity @s[type=player] unless score @s in.ragnarok matches 20.. run return run function incendium:item/ragnarok/fail

# tag arrow
tag @s add in.ragnarok_arrow
tag @s[type=spectral_arrow] add in.glowing

# specific shot data if a mob holds ragnarok and slows their shot rate
execute on origin if entity @s[type=!player] run scoreboard players reset @s[scores={in.idle=3..}] in.idle
execute on origin if entity @s[type=!player] run function incendium:item/ragnarok/mob_shot
execute on origin if entity @s[type=!player] unless score @s in.idle matches 3.. run return fail

# sound
playsound entity.lightning_bolt.thunder player @a[distance=..24] ~ ~ ~ 1 2

# math to calc distance
execute on origin store result score @n[tag=in.ragnarok_arrow,distance=..3,type=#minecraft:arrows] in.ragnarok run scoreboard players get @s in.ragnarok
scoreboard players operation $ragnarok in.dummy = @s in.ragnarok
scoreboard players operation $ragnarok in.dummy *= #4 in.constants
scoreboard players operation $ragnarok in.dummy /= #5 in.constants

scoreboard players operation $max_distance in.dummy = $ragnarok in.dummy
scoreboard players operation $max_distance in.dummy += $ragnarok in.dummy

# damage calc, increase with charge level and power
scoreboard players reset $power in.dummy
data modify entity @s data.power set from entity @s weapon.components."minecraft:enchantments"."minecraft:power"
execute if data entity @s data.power store result score $power in.dummy run data get entity @s weapon.components."minecraft:enchantments"."minecraft:power"

scoreboard players operation $damage in.dummy = @s in.ragnarok
scoreboard players operation $damage in.dummy -= #15 in.constants
scoreboard players operation $damage in.dummy /= #5 in.constants
scoreboard players operation $damage in.dummy += $power in.dummy


# gather data from arrow and orgin
execute on origin run data modify entity @n[type=#minecraft:arrows,tag=in.ragnarok_arrow,distance=..3] Rotation set from entity @s Rotation
data modify storage incendium:temp temp.rotation set from entity @s Rotation
execute on origin run execute as @s[tag=!in.UUID_checked] run function incendium:entity/uuid_tag/start
data modify storage incendium:temp temp.owner_seg1 set from entity @s Owner[0]
data modify storage incendium:temp temp.owner_seg2 set from entity @s Owner[1]
data modify storage incendium:temp temp.owner_seg3 set from entity @s Owner[2]
data modify storage incendium:temp temp.owner_seg4 set from entity @s Owner[3]

data modify storage incendium:temp temp.item set from entity @s item
execute store result storage incendium:temp temp.damage double 1 run scoreboard players get $damage in.dummy


# start shot
execute if score @s in.ragnarok matches 20.. anchored eyes rotated as @s positioned ^ ^ ^1 run function incendium:item/ragnarok/shot/start with storage incendium:temp temp

