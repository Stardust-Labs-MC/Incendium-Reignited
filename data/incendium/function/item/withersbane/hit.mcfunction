tag @s add in.withersbane_curse
playsound block.vault.open_shutter player @a[distance=..16] ~ ~ ~ 2 1.25 0.0
particle minecraft:wax_off ~ ~1 ~ 1 1 1 0.3 5 normal @a[distance=..128]
particle minecraft:trial_spawner_detection ~ ~1 ~ 1.5 1.5 1.5 0.05 5 normal @a[distance=..128]
effect give @s slowness 500 2 true


scoreboard players set $distance in.fire_laser 0
execute positioned ~ ~1.5 ~ if entity @e[type=#incendium:withersbane_targets,tag=!in.withersbane_curse,distance=..25] facing entity @n[type=#incendium:withersbane_targets,tag=!in.withersbane_curse,distance=..25] eyes run function incendium:item/withersbane/ray/start
