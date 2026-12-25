


# grab your UUID to asign to the projectile later
data modify storage incendium:temp temp.UUID set from entity @s UUID
data modify storage incendium:temp temp.rotate set from entity @s Rotation

# start a ray to figure out the projectile target location
execute anchored eyes rotated ~ ~5 positioned ^ ^-0.2 ^ run function incendium:item/dawnlight_spear/ray/start

# trigger a prismatica sword to start attacking
execute anchored eyes positioned ^ ^0.2 ^ run function incendium:item/prismatic_shield/prismatic_vault/summon_projectile with storage incendium:temp temp