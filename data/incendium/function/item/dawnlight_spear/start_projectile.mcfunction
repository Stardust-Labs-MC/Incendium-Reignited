

# visuals when jabbing
execute positioned ^ ^1.2 ^2 run function incendium:item/dawnlight_spear/jab_visuals

# create main projectile when not in cd
execute as @s[tag=!in.UUID_checked] run function incendium:entity/uuid_tag/start
execute unless score @s in.melee_cd matches 1.. run data modify storage incendium:temp temp.rotate set from entity @s Rotation
execute unless score @s in.melee_cd matches 1.. run data modify storage incendium:temp temp.UUID set from entity @s UUID
execute unless score @s in.melee_cd matches 1.. anchored eyes positioned ^ ^-0.2 ^2 if block ~ ~ ~ #incendium:air run function incendium:item/dawnlight_spear/summon_projectile with storage incendium:temp temp


# prismatica synergy: fire prismatic swords from your stock where your aiming regardless of your main cd
execute if score @s in.prismatic matches 5.. anchored eyes positioned ^ ^-0.2 ^2 if block ~ ~ ~ #incendium:air run function incendium:item/dawnlight_spear/prismatica_trigger


