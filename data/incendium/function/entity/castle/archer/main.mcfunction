#> from  ENCHANT incendium:technical/entity/archer
# @s: archer


### Check if I see a player
execute on target run tag @s add in.valid_player
execute if entity @n[type=!#incendium:other,tag=in.valid_player,distance=..80] facing entity @n[type=!#incendium:other,tag=in.valid_player,distance=..70] eyes run tag @s add in.engaged_player

### Change speed based on distance
attribute @s movement_speed base set 0.310
execute if entity @n[type=!#incendium:other,tag=in.valid_player,distance=10..] run attribute @s movement_speed base set 0.075


# Firework (..80 dist)
execute if entity @s[tag=in.choose_action,tag=in.loaded_firework,tag=in.engaged_player,predicate=incendium:chance/80_percent] facing entity @n[tag=in.valid_player,distance=11.5..80,type=!#incendium:other] feet run function incendium:entity/castle/archer/shoot/firework

execute if entity @s[tag=!in.choose_action,tag=!in.loaded,tag=in.engaged_player,predicate=incendium:chance/40_percent] facing entity @n[tag=in.valid_player,distance=..80,type=!#incendium:other] eyes run function incendium:entity/castle/archer/load_firework



tag @s remove in.engaged_player

execute if entity @s[predicate=incendium:chance/20_percent,tag=in.choose_action] unless entity @n[type=!#incendium:other,tag=in.valid_player,distance=..100] run function incendium:entity/castle/archer/unload

scoreboard players reset @s in.random
execute as @e[type=!#incendium:other,tag=in.valid_player,distance=..100] run tag @s remove in.valid_player

