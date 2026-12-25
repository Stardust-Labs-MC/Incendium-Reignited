
# as castle center
execute as @e[tag=in.castle_center,tag=!in.castle_center_conquered,type=marker] at @s if entity @p[distance=..128] run function incendium:entity/castle/center_tower/main
