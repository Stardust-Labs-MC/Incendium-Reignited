
execute store result score @s in.mob_health run data get entity @s Health


# scales on health
execute store result storage incendium:temp temp.damage int 1 run compute entity @s integer incendium:sacrifice_recoil
function incendium:item/greatsword_of_sacrifice/damage_macro with storage incendium:temp temp



scoreboard players reset @s in.mob_health