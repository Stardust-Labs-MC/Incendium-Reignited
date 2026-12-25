tp @s @s
scoreboard players add @s in.inferno_stunned 1
schedule function incendium:inferno/boss/shulker/entity/player_hurt_stunned_loop 1t replace
execute if score @s in.inferno_stunned matches 5.. run scoreboard players reset @s in.inferno_stunned
effect clear @s levitation