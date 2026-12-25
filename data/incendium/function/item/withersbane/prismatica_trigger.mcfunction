



data modify storage incendium:temp temp.pos.x set from entity @s Pos[0]
data modify storage incendium:temp temp.pos.y set from entity @s Pos[1]
data modify storage incendium:temp temp.pos.z set from entity @s Pos[2]
execute as @n[type=!#incendium:other,scores={in.prismatic=5..},distance=..6] run data modify storage incendium:temp temp.UUID set from entity @s UUID


execute as @n[type=!#incendium:other,scores={in.prismatic=5..},distance=..6] anchored eyes positioned ^ ^0.2 ^ run function incendium:item/prismatic_shield/prismatic_vault/summon_projectile with storage incendium:temp temp