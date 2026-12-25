#> from: incendium:inferno/boss/a_main_boss_events

#summon mobs
execute if score @s in.mob_tick matches 4000..4999 run function incendium:inferno/boss/summon_mobs/events
        
    #initiate chance
    execute if predicate incendium:tick/20 if predicate incendium:chance/5_percent if entity @s[tag=!in.hovering_inferno_in_attack] unless entity @n[distance=..32,type=vex,tag=in.inferno_entity] run function incendium:inferno/boss/summon_mobs/begin


#############
