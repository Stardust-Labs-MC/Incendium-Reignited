
# holding visuals
execute if predicate incendium:chance/10_percent run particle minecraft:enchant ~ ~1 ~ 1.5 1.5 1.5 0.1 1 normal @a[distance=..128]

execute if score @s in.db_combo matches 0 run function incendium:item/daybreaker/reset