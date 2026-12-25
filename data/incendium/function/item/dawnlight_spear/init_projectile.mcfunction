



# audiovisuals
playsound minecraft:entity.evoker.cast_spell player @a[distance=..16] ~ ~ ~ 1 0.75 0.5

# init important information
tag @s add in.attacking
tag @s add in.checked
scoreboard players set @s in.prismatic 24
data modify entity @s data.owner_seg1 set from storage incendium:temp temp.UUID[0]
data modify entity @s data.owner_seg2 set from storage incendium:temp temp.UUID[1]
data modify entity @s data.owner_seg3 set from storage incendium:temp temp.UUID[2]
data modify entity @s data.owner_seg4 set from storage incendium:temp temp.UUID[3]
data modify entity @s data.pos set from storage incendium:temp temp.pos
data modify entity @s data.power set value 0
data modify entity @s teleport_duration set value 6
data modify entity @s interpolation_duration set value 3


# record the damage enchant level of the spear used
execute if data entity @n[type=!#incendium:other,tag=in.prismatic_item_owner,distance=..12] SelectedItem.components."minecraft:enchantments"."minecraft:sharpness" store result entity @s data.enchant.sharpness float 0.5 run data get entity @n[tag=in.prismatic_item_owner] SelectedItem.components."minecraft:enchantments"."minecraft:sharpness"
execute if data entity @n[type=!#incendium:other,tag=in.prismatic_item_owner,distance=..12] SelectedItem.components."minecraft:enchantments"."minecraft:bane_of_arthropods" store result entity @s data.enchant.bane_of_arthropods float 1 run data get entity @n[tag=in.prismatic_item_owner] SelectedItem.components."minecraft:enchantments"."minecraft:bane_of_arthropods"
execute if data entity @n[type=!#incendium:other,tag=in.prismatic_item_owner,distance=..12] SelectedItem.components."minecraft:enchantments"."minecraft:smite" store result entity @s data.enchant.smite float 1 run data get entity @n[tag=in.prismatic_item_owner] SelectedItem.components."minecraft:enchantments"."minecraft:smite"
execute if data entity @n[type=!#incendium:other,tag=in.prismatic_item_owner,distance=..12] SelectedItem.components."minecraft:enchantments"."incendium:pork_cleaver" store result entity @s data.enchant.pork_cleaver float 1 run data get entity @n[tag=in.prismatic_item_owner] SelectedItem.components."incendium:pork_cleaver"


# begin function loop on the projectile using the prismatica loop
function incendium:item/prismatic_shield/prismatic_vault/main
