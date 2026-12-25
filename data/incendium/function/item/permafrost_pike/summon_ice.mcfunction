# from: enchantment/item/permafrost_pike
# @s: attacked mob

execute at @s run summon block_display ~-0.75 ~ ~-0.75 {Tags:[in.chilling_ice],\
    block_state:{id:"minecraft:ice"},interpolation_duration:20,teleport_duration:20,start_interpolation:0,\
    transformation:{\
        right_rotation:[0.0f, 1.0f, 0.0f, 0.0f],scale:[1.5f, 2.5f, 1.5f],left_rotation:[0.0f, 1.0f, 0.0f, 0.0f],translation:[0.0f, 0.0f, 0.0f]\
    }\
}

# Schedule the kill swap
execute as @n[type=block_display,tag=in.chilling_ice,tag=!in.scheduled,distance=..2] run function incendium:item/permafrost_pike/sched_ice