playsound minecraft:item.armor.equip_iron hostile @a[distance=..15] ~ ~ ~ 4 0.85 0.75
execute as @s[tag=in.knight_basic] run item replace entity @s weapon.mainhand with minecraft:golden_sword
execute as @s[tag=in.knight_elite] run item replace entity @s weapon.mainhand with minecraft:netherite_sword
execute if score %spawnitems_withersbane in.config matches 1 run loot replace entity @s[tag=in.knight_captain] weapon.mainhand loot incendium:item/weapon/withersbane
execute if score %spawnitems_withersbane in.config matches 0 run data modify entity @s[tag=in.knight_captain] equipment.mainhand set value {id:golden_sword,count:1,components:{enchantments:{smite:5}}}

tag @s add in.sword
tag @s add in.choose_action
tag @s remove in.pick
tag @s remove in.axe
