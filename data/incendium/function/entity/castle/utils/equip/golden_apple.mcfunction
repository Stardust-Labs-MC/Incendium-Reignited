playsound minecraft:item.armor.equip_generic hostile @a[distance=..30] ~ ~ ~ 4 0.85 0.75
item replace entity @s weapon.offhand with minecraft:golden_apple
tag @s add in.golden_apple
tag @s add in.choose_action
tag @s add in.offhand_item


attribute @s minecraft:movement_speed base set 0.1