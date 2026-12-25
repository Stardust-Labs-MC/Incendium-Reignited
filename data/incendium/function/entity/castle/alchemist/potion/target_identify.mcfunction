

# find the best valid target or ally

# if self is on fire take deal with that first
execute if entity @s[predicate=incendium:effect/on_fire,predicate=!incendium:effect/fire_resistance] run tag @s add in.target_ally_on_fire
execute if entity @s[tag=in.target_ally_on_fire] run return run tag @s add in.valid_target

execute as @e[type=!#incendium:other,predicate=incendium:entity/alchemist_target,limit=1,sort=random,distance=..16] run tag @s add in.valid_target


execute if entity @n[type=#incendium:piglins,tag=in.valid_target,tag=in.castle,distance=..16] run tag @s add in.target_ally_on_fire
execute at @n[tag=in.valid_target] if entity @n[tag=in.castle,distance=..5.5] run tag @s add in.target_ally_close
execute at @n[type=!#minecraft:undead,tag=in.valid_target] unless entity @n[tag=in.castle,distance=..5.5] run tag @s add in.alone_target
execute at @n[type=#minecraft:undead,tag=in.valid_target] run tag @s add in.undead_target

