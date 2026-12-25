
playsound minecraft:entity.generic.drink hostile @a[distance=..30] ~ ~ ~ 2 0.7 0.6
swing @s mainhand

effect clear @s
tag @s remove in.milk
tag @s remove in.mainhand_item
tag @s remove in.choose_action
attribute @s minecraft:movement_speed base reset
execute if predicate incendium:chance/50_percent run tag @s[tag=in.knight] remove in.milk_man
function incendium:entity/castle/knight/action/equip/sword