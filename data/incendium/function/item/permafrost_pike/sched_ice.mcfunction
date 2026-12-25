# from: function/item/permafrost_pike/summon_ice
# @s: ice block entity

execute store result score @s in.gametime run scoreboard players get %gametime in.gametime
scoreboard players add @s in.gametime 14
tag @s add in.scheduled
schedule function incendium:item/permafrost_pike/catch_sched 15t append