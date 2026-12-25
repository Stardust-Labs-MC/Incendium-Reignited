playsound minecraft:item.armor.equip_iron hostile @a[distance=..15] ~ ~ ~ 4 0.85 0.75
execute as @s[tag=in.knight_basic] run item replace entity @s weapon.mainhand with minecraft:golden_pickaxe
execute as @s[tag=!in.knight_basic] run item replace entity @s weapon.mainhand with minecraft:netherite_pickaxe

tag @s add in.pick
tag @s add in.choose_action
tag @s remove in.sword
tag @s remove in.axe
