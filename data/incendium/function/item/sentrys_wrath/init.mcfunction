# from: ./summon
# @s: marker

data modify entity @s Rotation set from storage incendium:temp temp.player.Rotation


tag @s add in.checked

data modify entity @s data.owner_seg1 set from entity @n[type=#minecraft:arrows,tag=in.sentry_arrow,distance=..5] Owner[0]
data modify entity @s data.owner_seg2 set from entity @n[type=#minecraft:arrows,tag=in.sentry_arrow,distance=..5] Owner[1]
data modify entity @s data.owner_seg3 set from entity @n[type=#minecraft:arrows,tag=in.sentry_arrow,distance=..5] Owner[2]
data modify entity @s data.owner_seg4 set from entity @n[type=#minecraft:arrows,tag=in.sentry_arrow,distance=..5] Owner[3]
data modify entity @s data.potion set from entity @n[type=#minecraft:arrows,tag=in.sentry_arrow,distance=..5] item.components."minecraft:potion_contents"
function incendium:item/sentrys_wrath/uuid_tag with entity @s data

function incendium:item/sentrys_wrath/shot/find with entity @s data