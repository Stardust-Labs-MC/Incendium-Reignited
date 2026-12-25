#> from: incendium:entity/castle/paratrooper/a_main


#no target found
tag @s remove in.piglin_has_target

#search target, give tag
execute on target run tag @s[distance=..80] add in.temp_target

#if has target
execute if entity @n[type=!#incendium:other,tag=in.temp_target,distance=..80] run function incendium:entity/castle/paratrooper/player_found

#remove previous target tag
tag @e[type=!#incendium:other,tag=in.temp_target,distance=..80] remove in.temp_target

