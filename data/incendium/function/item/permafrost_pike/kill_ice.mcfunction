# from: function/item/permafrost_pike/catch_sched
# @s: ice block entity

execute at @s run particle minecraft:block{block_state:{id:"minecraft:blue_ice"}} ~ ~ ~ 1 2 1 2 30 normal @a[distance=..128]
execute at @s run playsound minecraft:block.glass.break master @a[distance=..16] ~ ~ ~ 0.75 0.75

kill @s