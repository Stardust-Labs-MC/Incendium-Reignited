



execute unless entity @s[scores={in.idle=1..}] if entity @s[tag=!in.pylon_trident_interaction_on] positioned ~ ~3 ~ if entity @n[type=tnt,distance=..5,nbt={fuse:1s}] if block ~ ~ ~ #lightning_rods run fill ~ ~ ~ ~ ~ ~ air destroy
execute if entity @p[distance=..64] unless entity @s[scores={in.idle=1..}] if entity @s[tag=!in.pylon_trident_interaction_on] positioned ~ ~3 ~ unless block ~ ~ ~ #lightning_rods run function incendium:entity/voltaic/trident/break_mechanism

#spiral partaicle
# create random numbers to be used for the incoming particles
execute store result storage incendium:temp temp.height double 1 run random value -1..1
execute store result storage incendium:temp temp.xz double 1 run random value 1..360
execute store result storage incendium:temp temp.y double 1 run random value -60..25
execute unless entity @s[scores={in.idle=1..}] if entity @s[tag=!in.pylon_trident_interaction_on] as @n[type=item_display,tag=in.pylon_trident,distance=..10] at @s run function incendium:entity/voltaic/trident/particle_spiral with storage incendium:temp temp
# particles when landed
execute if entity @s[tag=in.pylon_trident_interaction_on] at @s run function incendium:entity/voltaic/trident/falling_anim/particle_landed with storage incendium:temp temp

execute if entity @s[tag=!in.pylon_trident_interaction_on] positioned ~ ~2 ~ run particle minecraft:electric_spark ~ ~ ~ .3 1.5 .3 .2 2 normal @a[distance=..128]
execute if entity @s[tag=in.pylon_trident_interaction_on] positioned ~ ~1 ~ run particle minecraft:electric_spark ~ ~ ~ .3 0.75 .3 .2 2 normal @a[distance=..128]

scoreboard players add @s[scores={in.idle=1..}] in.idle 1


execute if score @s[tag=!in.pylon_trident_interaction_on] in.idle matches 1.. run function incendium:entity/voltaic/trident/falling_anim/a_main

execute as @n[type=marker,tag=in.air_vent,distance=..50] at @s run function incendium:entity/voltaic/air_vent/main
