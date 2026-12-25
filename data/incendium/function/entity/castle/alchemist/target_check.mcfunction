#> from  ENCHANT incendium:technical/entity/castle/alchemist

#checks if there's a target and 
    # >> runs every 10 ticks
    # >> unless it is has already targetted a player + piglins nearby

# get current health
execute store result score @s in.mob_health run data get entity @s Health

#search target, give tag
execute on target run tag @s[distance=..16] add in.temp_target

# reset tags and speed before checking target specifics
    # friends nearby tag has some freeway so it only goes away if to far from friends to prevent it reseting as much
tag @s remove in.has_target
tag @s remove in.target_close
tag @s remove in.retreat
execute unless entity @n[type=#incendium:piglins,distance=0.01..14,tag=in.castle,tag=!in.alchemist] run tag @s remove in.friends_nearby


#if has target
execute if entity @n[type=!#incendium:other,tag=in.temp_target,distance=..16] run tag @s add in.has_target
execute if entity @n[type=!#incendium:other,tag=in.temp_target,distance=..16] if entity @n[distance=0.01..12,tag=in.castle,tag=!in.alchemist,type=#incendium:piglins] run tag @s[predicate=incendium:is/on_ground] add in.friends_nearby


# adjust speed and go into retreat mode depending on how close to target
execute if entity @n[type=!#incendium:other,tag=in.temp_target,distance=..7] run tag @s add in.retreat
attribute @s[tag=in.retreat] movement_speed base set 0
execute unless entity @n[type=!#incendium:other,tag=in.temp_target,distance=..11] run attribute @s movement_speed base reset


#remove targets tag
execute on target run tag @s[distance=..24] remove in.temp_target
