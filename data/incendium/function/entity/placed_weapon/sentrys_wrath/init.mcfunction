

execute as @n[type=item,nbt={Item:{id:'minecraft:crossbow'}},distance=..2] run function incendium:entity/placed_weapon/sentrys_wrath/setup
kill @s[type=minecraft:armor_stand]