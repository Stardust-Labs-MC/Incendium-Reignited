# archived file

scoreboard players add @s in.mob_tick2 1



execute if score @s in.mob_tick2 matches 505..510 if block ^ ^ ^.5 #incendium:permeable run tp @s ^ ^ ^.5
execute if score @s in.mob_tick2 matches 511..518 if block ^ ^ ^.5 #incendium:permeable run tp @s ^ ^ ^.25


execute if score @s in.mob_tick2 matches 511..512 run data modify entity @s NoAI set value 0b



execute if predicate incendium:chance/15_percent if score @s in.mob_tick2 matches 520 run function incendium:inferno/boss/dash/begin_dash_random with entity @s data




execute if score @s in.mob_tick2 matches 530 run scoreboard players set @s in.mob_tick2 -1