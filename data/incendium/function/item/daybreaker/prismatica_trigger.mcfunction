

execute as @s[tag=!in.UUID_checked] run function incendium:entity/uuid_tag/start

# grab your UUID and rotation to asign to the projectile later
data modify storage incendium:temp temp.UUID set from entity @s UUID

# start a ray to figure out the projectile target location
execute anchored eyes rotated ~ 90 positioned ^ ^ ^ run function incendium:item/dawnlight_spear/ray/start

# trigger a prismatica sword to start attacking
execute anchored eyes positioned ^ ^0.2 ^ run function incendium:item/prismatic_shield/prismatic_vault/summon_projectile with storage incendium:temp temp