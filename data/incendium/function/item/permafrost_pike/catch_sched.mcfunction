# from: function/item/permafrost_pike/sched_ice
# @s: server

execute store result score %current in.gametime run scoreboard players get %gametime in.gametime

execute as @e[tag=in.scheduled,tag=in.chilling_ice,type=block_display] if score @s in.gametime <= %current in.gametime at @s run function incendium:item/permafrost_pike/kill_ice