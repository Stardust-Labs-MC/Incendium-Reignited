# main

# holding visuals
execute if predicate incendium:chance/60_percent run particle minecraft:dust{color:[1.0, 0.2, 0.0], scale:1.0} ~ ~1 ~ 0.6 0.6 0.6 0 2 normal @a[distance=..128]


execute if score @s in.shield_cd matches 0 unless predicate incendium:holding/scarlet_rapier/any_parry run function incendium:item/scarlet_rapier/reset_parry
