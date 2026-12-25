# initial burning state


# visuals
execute if predicate incendium:chance/20_percent run particle minecraft:angry_villager ~ ~1 ~ 0.4 0 0.4 1 1 normal @a[distance=..128]
execute if predicate incendium:chance/33_percent run particle minecraft:lava ~ ~ ~ 0.1 0.1 0.1 0.03 1 normal @a[distance=..128]
execute if predicate incendium:chance/5_percent run playsound minecraft:entity.ghast.ambient neutral @a[distance=..20] ~ ~ ~ 1 0.7
execute if predicate incendium:chance/25_percent run playsound minecraft:entity.blaze.burn neutral @a[distance=..20] ~ ~ ~ 1 1.8
execute as @s[tag=!in.soul_flame,tag=!in.copper_flame] run particle minecraft:flame ~ ~ ~ 0.5 0.5 0.5 0.02 9 normal @a[distance=..128]
execute as @s[tag=in.soul_flame,tag=!in.copper_flame] run particle minecraft:soul_fire_flame ~ ~ ~ 0.5 0.5 0.5 0.02 9 normal @a[distance=..128]
execute as @s[tag=!in.soul_flame,tag=in.copper_flame] run particle minecraft:copper_fire_flame ~ ~ ~ 0.5 0.5 0.5 0.02 9 normal @a[distance=..128]


# cosmitic fire swap
execute at @s as @s[tag=!in.soul_flame,tag=!in.copper_flame] if items entity @n[type=minecraft:item,distance=..1] container.0 #incendium:soul_fire_items run function incendium:entity/pyre_ghastling/fire_colors/soul_fire

execute at @s as @s[tag=!in.copper_flame,tag=!in.soul_flame] if items entity @n[type=minecraft:item,distance=..1] container.0 #incendium:copper_fire_items run function incendium:entity/pyre_ghastling/fire_colors/copper_fire


# relect fireballs nearby
execute as @n[distance=..35,tag=!in.reflected,predicate=incendium:is/left_owner,type=fireball] at @s on origin if entity @s[distance=4..,type=ghast] as @n[distance=..1,tag=!in.reflected,predicate=incendium:is/left_owner,type=fireball] run tag @s add in.pyre_ghastling_target
execute if predicate incendium:chance/10_percent if entity @n[distance=..35,tag=!in.reflected,tag=in.pyre_ghastling_target,predicate=incendium:is/left_owner,type=fireball] positioned ~ ~0.6 ~ facing entity @n[distance=..35,tag=!in.reflected,tag=in.pyre_ghastling_target,predicate=incendium:is/left_owner,type=fireball] feet run function incendium:entity/pyre_ghastling/ray/start

tag @n[tag=in.pyre_ghastling_target,type=fireball] remove in.pyre_ghastling_target

# magic flower denied
execute if predicate incendium:is/age_locked run function incendium:entity/pyre_ghastling/reject_flower