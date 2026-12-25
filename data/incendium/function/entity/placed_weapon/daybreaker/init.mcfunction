#> from: incendium:entity/placed_weapon/init


execute if score %spawnitems_daybreaker in.config matches 1 as @n[type=glow_item_frame,tag=in.placed_daybreaker_frame,tag=!in.checked,distance=..5] run loot replace entity @s contents loot incendium:item/weapon/daybreaker
execute as @n[type=glow_item_frame,tag=in.placed_daybreaker_frame,tag=!in.checked,distance=..5] run tag @s remove in.placed_daybreaker_frame

kill @s[type=armor_stand,tag=in.placed_weapon_daybreaker]