#> from  ENCHANT incendium:technical/entity/blacksmith
# @s: blacksmith

tag @s remove in.jump_ready


execute store result score @s in.mob_health run data get entity @s Health

execute on target run tag @s[type=!#incendium:other,predicate=incendium:player/gamemode_living] add in.found_player
execute if score %blacksmithgriefing in.config matches 1 if entity @n[type=!#incendium:other,tag=in.found_player,distance=..15] if entity @s[tag=!in.tnt_thrown,tag=!in.panic_tnt] if score @s in.mob_health <= #10 in.constants run function incendium:entity/castle/blacksmith/tnt/ready_tnt
execute if entity @n[type=!#incendium:other,tag=in.found_player,predicate=incendium:is/on_ground,distance=..20] run tag @s add in.jump_ready
execute on target run tag @s[type=!#incendium:other] remove in.found_player



scoreboard players remove @s[scores={in.idle=1..}] in.idle 1
execute if score @s in.idle matches ..0 run tag @s remove in.hammer_time
execute if predicate incendium:is/on_ground if score @s in.idle matches ..0 run scoreboard players reset @s in.idle