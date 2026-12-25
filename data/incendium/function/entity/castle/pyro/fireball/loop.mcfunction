# loops the code at active targets
execute as @e[tag=in.pyro_fireball,tag=in.checked,type=marker] run execute at @s run function incendium:entity/castle/pyro/fireball/find


execute as @e[tag=in.pyro_lava_floor,type=area_effect_cloud] run execute at @s run function incendium:entity/castle/pyro/fireball/lava_floor
