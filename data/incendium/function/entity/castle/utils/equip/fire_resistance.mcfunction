playsound minecraft:item.armor.equip_gold hostile @a[distance=..30] ~ ~ ~ 4 0.85 0.75
item replace entity @s weapon.mainhand with minecraft:potion[potion_contents={potion:"minecraft:fire_resistance"}]
tag @s add in.fire_resistance
tag @s add in.choose_action
tag @s add in.mainhand_item

tag @s remove in.sword
tag @s remove in.pick
tag @s remove in.axe

attribute @s minecraft:movement_speed base set 0.1