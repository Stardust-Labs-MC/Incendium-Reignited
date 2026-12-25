

scoreboard players add @s in.short_num 1

execute if score @s in.short_num matches 1 if entity @n[type=blaze,tag=in.hovering_inferno,scores={in.short_num=1},limit=1,distance=0.001..32] run return run function incendium:inferno/create_bossbar
execute if score @s in.short_num matches 2 if entity @n[type=blaze,tag=in.hovering_inferno,scores={in.short_num=2},limit=1,distance=0.001..32] run return run function incendium:inferno/create_bossbar
execute if score @s in.short_num matches 3 if entity @n[type=blaze,tag=in.hovering_inferno,scores={in.short_num=3},limit=1,distance=0.001..32] run return run function incendium:inferno/create_bossbar
execute if score @s in.short_num matches 4 if entity @n[type=blaze,tag=in.hovering_inferno,scores={in.short_num=4},limit=1,distance=0.001..32] run return run function incendium:inferno/create_bossbar

execute store result entity @s data.bossbar int 1 run scoreboard players get @s in.short_num
function incendium:inferno/create_bossbar_macro with entity @s data
