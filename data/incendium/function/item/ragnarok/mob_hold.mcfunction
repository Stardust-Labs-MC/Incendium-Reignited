

# reset non player shot data if no target
execute on target run tag @s add in.valid_target



execute unless entity @n[type=!#incendium:other,tag=in.valid_target,distance=..64] run scoreboard players reset @s in.idle
execute unless entity @n[type=!#incendium:other,tag=in.valid_target,distance=..64] run attribute @s movement_speed base reset



tag @n[type=!#incendium:other,tag=in.valid_target] remove in.valid_target