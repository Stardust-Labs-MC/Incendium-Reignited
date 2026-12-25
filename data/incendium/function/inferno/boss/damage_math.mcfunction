


$scoreboard players set @s in.damage $(current_attack_damage)

execute store result score @s in.divide run scoreboard players get %inferno_damage_scale in.config

scoreboard players operation @s in.damage *= @s in.divide

scoreboard players operation @s in.damage /= #10 in.constants

execute store result storage incendium:temp temp.damage int 1 run scoreboard players get @s in.damage