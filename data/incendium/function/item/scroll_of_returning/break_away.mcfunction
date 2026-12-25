


data modify entity @s view_range set value 0
execute at @s if predicate incendium:chance/60_percent run return run function incendium:item/scroll_of_returning/break_away_success

particle reverse_portal ~ ~ ~ 0 0 0 1.4 120 normal @a[distance=..128]
particle soul_fire_flame ~ ~ ~ 0 0 0 1 30 normal @a[distance=..128]
playsound item.wolf_armor.crack player @a[distance=..15] ~ ~ ~ 2 0.5
