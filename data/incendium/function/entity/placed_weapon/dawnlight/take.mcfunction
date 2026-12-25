advancement revoke @s only incendium:technical/take_placed_weapon/dawnlight

execute positioned as @n[type=item_display,tag=in.dawnlight,distance=..20] at @s run particle minecraft:wax_off ~ ~ ~ .3 2 .3 10 6

execute unless slots entity @s incendium:has_empty_space if data entity @n[type=item_display,tag=in.dawnlight,distance=..20] item.components."minecraft:custom_model_data" at @s run loot spawn ~ ~1 ~ loot incendium:item/weapon/dawnlight_spear
execute if slots entity @s incendium:has_empty_space if data entity @n[type=item_display,tag=in.dawnlight,distance=..20] item.components."minecraft:custom_model_data" run loot give @s loot incendium:item/weapon/dawnlight_spear
execute unless data entity @n[type=item_display,tag=in.dawnlight,distance=..20] item.components."minecraft:custom_model_data" run give @s iron_spear[enchantments={smite:5,unbreaking:3}]
 
execute positioned as @n[type=item_display,tag=in.dawnlight,distance=..20] run function incendium:entity/placed_weapon/take

kill @n[type=interaction,tag=in.dawnlight_interaction,distance=..20]
kill @n[type=item_display,tag=in.dawnlight,distance=..20]