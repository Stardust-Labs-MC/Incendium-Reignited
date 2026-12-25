

scoreboard players set $distance in.dummy 0
execute if entity @s[advancements={incendium:technical/restless_nature/used_on_block={netherrack=true}}] anchored eyes run function incendium:item/restless_nature/find_block {block:netherrack}
execute if entity @s[advancements={incendium:technical/restless_nature/used_on_block={soul_sand=true}}] anchored eyes run function incendium:item/restless_nature/find_block {block:soul_sand}
execute if entity @s[advancements={incendium:technical/restless_nature/used_on_block={crimson_nylium=true}}] anchored eyes run function incendium:item/restless_nature/find_block {block:crimson_nylium}
execute if entity @s[advancements={incendium:technical/restless_nature/used_on_block={warped_nylium=true}}] anchored eyes run function incendium:item/restless_nature/find_block {block:warped_nylium}
execute if entity @s[advancements={incendium:technical/restless_nature/used_on_block={warped_wart_block=true}}] anchored eyes run function incendium:item/restless_nature/find_block {block:warped_wart_block}

advancement revoke @s only incendium:technical/restless_nature/used_on_block
