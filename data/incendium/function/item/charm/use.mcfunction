

advancement revoke @s only incendium:technical/used_charm

execute if entity @n[type=marker,tag=in.altar,distance=..20] unless entity @n[type=item_display,tag=in.charm,distance=..48] unless entity @n[type=blaze,tag=in.hovering_inferno,distance=..48] at @s run return run function incendium:inferno/spawning/nether_star/item_throw
function incendium:item/charm/fail




