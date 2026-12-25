#> from: incendium:inferno/boss/a_main_boss_events

# PHASE 2 EVENTS


#blaze rod rings
execute if score @s in.mob_tick matches 5000..5999 run function incendium:inferno/boss/blaze_rod/events/events with entity @s data
      

# summon shulker // 

    # garunteed if it has never occured prior, but otherwise can be skipped occasionally
    execute if entity @s[tag=in.hovering_inferno_shulker_used_prior] if score @s in.mob_phase_tick matches 700..800 if predicate incendium:chance/50_percent run scoreboard players set @s in.mob_phase_tick 800

# initiate if it wasnt skipped
execute if entity @s[tag=!in.hovering_inferno_in_attack] if score @s in.mob_phase_tick matches 700..760 run function incendium:inferno/boss/shulker/events/begin

    execute if score @s in.mob_tick matches 7000..7999 run function incendium:inferno/boss/shulker/events/events with entity @s data


#############
