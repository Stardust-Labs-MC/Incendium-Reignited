summon marker ~ ~ ~ {Tags:["in.air_vent","in.structure_asset"]}


execute as @n[tag=in.air_vent,distance=..10,type=marker] run function incendium:entity/voltaic/air_vent/init

kill @s[type=minecraft:armor_stand]