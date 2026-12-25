# @s: shot fired by firestorm


#sound
playsound entity.blaze.shoot player @a[distance=..15] ~ ~ ~ 1 1.7

# store data user of shot
execute on origin run execute as @s[tag=!in.UUID_checked] run function incendium:entity/uuid_tag/start
data modify entity @s data.owner_seg1 set from entity @s Owner[0]
data modify entity @s data.owner_seg2 set from entity @s Owner[1]
data modify entity @s data.owner_seg3 set from entity @s Owner[2]
data modify entity @s data.owner_seg4 set from entity @s Owner[3]
data modify storage incendium:temp temp set from entity @s data

# decrease total shot count
execute on origin run function incendium:item/firestorm/unload

# start the firestorm special shot on arrow orgin
execute on origin at @s anchored eyes positioned ^ ^-0.4 ^0.2 run function incendium:item/firestorm/shot/start

# we are done here goodbye
kill @s[type=#arrows]

