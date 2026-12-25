# main

execute on target run tag @s add in.valid_player
rotate @s facing entity @n[type=!#incendium:other,tag=in.valid_player,distance=..40]


execute as @e[type=!#incendium:other,tag=in.valid_player,distance=..100] run tag @s remove in.valid_player
