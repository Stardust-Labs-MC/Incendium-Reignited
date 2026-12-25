playsound minecraft:item.armor.equip_iron hostile @a[distance=..15] ~ ~ ~ 4 0.85 0.75
execute as @s[tag=in.knight_basic] run item replace entity @s weapon.mainhand with minecraft:golden_axe[attribute_modifiers=[{"type": "minecraft:attack_damage","amount": 4.0,"id": "minecraft:base_attack_damage","operation": "add_value","slot": "mainhand"}]]
execute as @s[tag=!in.knight_basic] run item replace entity @s weapon.mainhand with minecraft:netherite_axe[attribute_modifiers=[{"type": "minecraft:attack_damage","amount": 6.0,"id": "minecraft:base_attack_damage","operation": "add_value","slot": "mainhand"}]]

tag @s add in.axe
tag @s add in.choose_action
tag @s remove in.pick
tag @s remove in.sword
