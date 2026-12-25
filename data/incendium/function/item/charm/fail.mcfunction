
particle minecraft:lava ^ ^1.8 ^0.2 0 0 0 1 20 normal @a[distance=..128]
playsound block.fire.extinguish player @a[distance=..3] ~ ~ ~ 2 0.75
execute if entity @n[type=marker,tag=in.altar,distance=..256] run function incendium:item/charm/fail_guide

execute unless predicate incendium:player/creative_spectator run loot spawn ~ ~ ~ loot incendium:item/tool/charm