
execute if score %spawnitems_multiplex in.config matches 1 as @n[type=glow_item_frame,tag=in.placed_multiplex_frame,tag=!in.checked,distance=..5] run loot replace entity @s contents loot incendium:item/weapon/multiplex
execute as @n[type=glow_item_frame,tag=in.placed_multiplex_frame,tag=!in.checked,distance=..5] run tag @s remove in.placed_multiplex_frame

kill @s[type=armor_stand,tag=in.placed_weapon_multiplex]