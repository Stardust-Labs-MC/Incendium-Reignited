
# checked
tag @s add in.checked
data modify entity @s data.owner_seg1 set from entity @n[type=!#incendium:other,tag=in.self] UUID[0]
data modify entity @s data.owner_seg2 set from entity @n[type=!#incendium:other,tag=in.self] UUID[1]
data modify entity @s data.owner_seg3 set from entity @n[type=!#incendium:other,tag=in.self] UUID[2]
data modify entity @s data.owner_seg4 set from entity @n[type=!#incendium:other,tag=in.self] UUID[3]
function incendium:item/voltaic_trident/uuid_tag with entity @s data

# start the loop
function incendium:item/voltaic_trident/main_loop
