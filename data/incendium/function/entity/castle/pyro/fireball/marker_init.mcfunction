# from: ./summon
# @s: marker

execute at @s as @n[tag=in.pyro,distance=..5,type=piglin] on target run tag @s add in.valid_player

rotate @s facing entity @n[type=!#incendium:other,tag=in.valid_player,distance=..100] eyes
execute as @e[type=!#incendium:other,tag=in.valid_player,distance=..100] run tag @s remove in.valid_player

tag @s add in.checked

execute at @s if entity @s[tag=in.pyro_fireball_left] run rotate @s ~-15 ~
execute at @s if entity @s[tag=in.pyro_fireball_right] run rotate @s ~15 ~
execute at @s if entity @s[tag=in.pyro_fireball] run function incendium:entity/castle/pyro/fireball/find


