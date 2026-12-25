tag @s add in.piglin_has_target

#init
execute unless score @s in.mob_tick matches 0.. if entity @n[type=!#incendium:other,tag=in.temp_target,distance=12..80] run function incendium:entity/castle/paratrooper/flight/start_sequence