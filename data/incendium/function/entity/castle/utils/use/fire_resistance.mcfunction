
playsound minecraft:entity.generic.drink hostile @a[distance=..30] ~ ~ ~ 2 0.7 0.6
swing @s mainhand

effect give @s fire_resistance 180 0
tag @s remove in.fire_resistance
tag @s remove in.mainhand_item
tag @s remove in.choose_action


attribute @s minecraft:movement_speed base reset

tag @s[predicate=incendium:chance/85_percent] remove in.fire_man


function incendium:entity/castle/knight/action/equip/sword