#> from  ENCHANT incendium:technical/entity/castle/alchemist

# runs every tick


# in.mob_tick = heal spell tick
# in.mob_tick2 = potion tick



#healing spell if allies nearby
    # if in the healing intro sequence then don't go any further in the function
    # if no longer any allies in range then reset heal process
execute if entity @s[tag=in.friends_nearby,tag=!in.heal_spell] run function incendium:entity/castle/alchemist/heal/sequence
execute if score @s[tag=in.friends_nearby] in.mob_tick matches 1..39 run return fail
execute if score @s[tag=!in.friends_nearby] in.mob_tick matches 1.. run function incendium:entity/castle/alchemist/heal/end



#invisibility chance (chances rise at lower healths)
    execute if entity @s[tag=!in.alchemist_using_potion,tag=in.has_target,scores={in.mob_health=16..30}] if predicate incendium:chance/0.5_percent run function incendium:entity/castle/alchemist/invis/start_invis
    execute if entity @s[tag=!in.alchemist_using_potion,tag=in.has_target,scores={in.mob_health=1..15}] if predicate incendium:chance/2_percent run function incendium:entity/castle/alchemist/invis/start_invis


#splash potion chance (Less likely if in healing mode)
    execute if entity @s[tag=in.has_target,tag=!in.friends_nearby,tag=!in.alchemist_using_potion] if predicate incendium:chance/8_percent run function incendium:entity/castle/alchemist/potion/start_throw_potion
        execute if entity @s[tag=in.has_target,tag=in.friends_nearby,tag=!in.alchemist_using_potion] if predicate incendium:chance/6_percent run function incendium:entity/castle/alchemist/potion/start_throw_potion


