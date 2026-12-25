#> from  ENCHANT incendium:technical/entity/castle


tag @s[tag=in.engaged_player] remove in.engaged_player


execute at @s on target if entity @s run tag @s add in.found_player



execute if entity @n[type=!#incendium:other,tag=in.found_player,distance=3..25] run tag @s add in.engaged_player



execute on target run tag @s remove in.found_player
