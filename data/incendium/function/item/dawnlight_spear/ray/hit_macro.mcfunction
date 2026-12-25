
# audionvisuals
particle minecraft:instant_effect{color:[1,1,1]} ~ ~0.5 ~ 0 0 0 1 80 normal @a[distance=..128]

particle minecraft:instant_effect{color:[0.8,0.1,0.1],power:3} ~ ~0.5 ~ 0 0 0 2 30 normal @a[distance=..128]
particle minecraft:instant_effect{color:[0.1,0.8,0.1],power:3} ~ ~0.5 ~ 0 0 0 2 30 normal @a[distance=..128]
particle minecraft:instant_effect{color:[0.1,0.1,0.8],power:3} ~ ~0.5 ~ 0 0 0 2 30 normal @a[distance=..128]
particle minecraft:instant_effect{color:[0.8,0.8,0.1],power:3} ~ ~0.5 ~ 0 0 0 2 30 normal @a[distance=..128]
particle minecraft:instant_effect{color:[0.1,0.8,0.8],power:3} ~ ~0.5 ~ 0 0 0 2 30 normal @a[distance=..128]
particle minecraft:instant_effect{color:[0.8,0.1,0.8],power:3} ~ ~0.5 ~ 0 0 0 2 30 normal @a[distance=..128]

particle explosion ~ ~0.5 ~ 0 0 0 1 1 normal @a[distance=..128]
particle end_rod ~ ~0.5 ~ 0.0 0.0 0.0 0.2 80 normal @a[distance=..128]
playsound entity.generic.explode player @a[distance=..15] ~ ~ ~ 1.5 0.8


# give glowing effect
$execute as @e[type=!#incendium:other,distance=..2.75,predicate=!incendium:player/creative_spectator] unless entity @s[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] run effect give @s glowing 12 0 true

# damage macro that changes based on the spears enchant level
$execute unless data entity @s data.enchant as @e[type=!#incendium:other,distance=..2.75,predicate=!incendium:player/creative_spectator] unless entity @s[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] run return run damage @s 7 incendium:holy_blight by @n[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)]

execute if data entity @s data.enchant.sharpness store result score @s in.damage run data get entity @s data.enchant.sharpness
execute if data entity @s data.enchant.sharpness run scoreboard players operation @s in.damage += #7 in.constants
execute if data entity @s data.enchant.sharpness store result entity @s data.power int 1 run scoreboard players get @s in.damage
$execute if data entity @s data.enchant.sharpness as @e[type=!#incendium:other,distance=..2.75,predicate=!incendium:player/creative_spectator] unless entity @s[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] run return run function incendium:item/dawnlight_spear/ray/enchant_damage with entity @n[type=item_display,distance=..2] data

execute if data entity @s data.enchant.bane_of_arthropods store result score @s in.damage run data get entity @s data.enchant.bane_of_arthropods
execute if data entity @s data.enchant.bane_of_arthropods run scoreboard players operation @s in.damage += #7 in.constants
execute if data entity @s data.enchant.bane_of_arthropods store result entity @s data.power int 1 run scoreboard players get @s in.damage
$execute if data entity @s data.enchant.bane_of_arthropods as @e[type=!#incendium:other,distance=..2.75,predicate=!incendium:player/creative_spectator,type=#sensitive_to_bane_of_arthropods] unless entity @s[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] run function incendium:item/dawnlight_spear/ray/enchant_damage with entity @n[type=item_display,distance=..2] data
$execute if data entity @s data.enchant.bane_of_arthropods as @e[type=!#incendium:other,distance=..2.75,predicate=!incendium:player/creative_spectator,type=!#sensitive_to_bane_of_arthropods] unless entity @s[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] run return run damage @s 7 incendium:holy_blight by @n[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)]

execute if data entity @s data.enchant.smite store result score @s in.damage run data get entity @s data.enchant.smite
execute if data entity @s data.enchant.smite run scoreboard players operation @s in.damage += #7 in.constants
execute if data entity @s data.enchant.smite store result entity @s data.power int 1 run scoreboard players get @s in.damage
$execute if data entity @s data.enchant.smite as @e[type=!#incendium:other,distance=..2.75,predicate=!incendium:player/creative_spectator,type=#sensitive_to_smite] unless entity @s[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] run function incendium:item/dawnlight_spear/ray/enchant_damage with entity @n[type=item_display,distance=..2] data
$execute if data entity @s data.enchant.smite as @e[type=!#incendium:other,distance=..2.75,predicate=!incendium:player/creative_spectator,type=!#sensitive_to_smite] unless entity @s[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] run return run damage @s 7 incendium:holy_blight by @n[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)]

execute if data entity @s data.enchant.pork_cleaver store result score @s in.damage run data get entity @s data.enchant.pork_cleaver
execute if data entity @s data.enchant.pork_cleaver run scoreboard players operation @s in.damage += #7 in.constants
execute if data entity @s data.enchant.pork_cleaver store result entity @s data.power int 1 run scoreboard players get @s in.damage
$execute if data entity @s data.enchant.pork_cleaver as @e[type=!#incendium:other,distance=..2.75,predicate=!incendium:player/creative_spectator,type=#sensitive_to_pork_cleaver] unless entity @s[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] run function incendium:item/dawnlight_spear/ray/enchant_damage with entity @n[type=item_display,distance=..2] data
$execute if data entity @s data.enchant.pork_cleaver as @e[type=!#incendium:other,distance=..2.75,predicate=!incendium:player/creative_spectator,type=!#sensitive_to_pork_cleaver] unless entity @s[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] run return run damage @s 7 incendium:holy_blight by @n[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)]
