

advancement revoke @s only incendium:technical/take_placed_weapon/voltaic_trident
execute if entity @n[type=interaction,tag=in.pylon_trident_interaction,tag=!in.pylon_trident_interaction_on,distance=..20] run return run function incendium:entity/voltaic/trident/take_trident_fail


execute positioned as @n[type=item_display,tag=in.pylon_trident,distance=..20] run particle minecraft:wax_off ~ ~ ~ .3 2 .3 10 6

execute unless slots entity @s incendium:has_empty_space if data entity @n[type=item_display,tag=in.pylon_trident,distance=..20] item.components."minecraft:custom_model_data" at @s run loot spawn ~ ~1 ~ loot incendium:item/weapon/voltaic_trident
execute if slots entity @s incendium:has_empty_space if data entity @n[type=item_display,tag=in.pylon_trident,distance=..20] item.components."minecraft:custom_model_data" run loot give @s loot incendium:item/weapon/voltaic_trident
execute unless data entity @n[type=item_display,tag=in.pylon_trident,distance=..20] item.components."minecraft:custom_model_data" run give @s trident[enchantments={channeling:1,unbreaking:3}]
 
execute positioned as @n[type=item_display,tag=in.pylon_trident,distance=..20] run function incendium:entity/placed_weapon/take


kill @n[type=interaction,tag=in.pylon_trident_interaction,distance=..20]
kill @n[type=item_display,tag=in.pylon_trident,distance=..20]


