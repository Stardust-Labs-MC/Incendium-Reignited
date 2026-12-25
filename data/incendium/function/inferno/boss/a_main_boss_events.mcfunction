#> from: incendium:inferno/boss/a_main



#controls all events/attacks/phases

#runs every second
execute if predicate incendium:tick/20 run function incendium:inferno/boss/clock_second with entity @s data

#if no players remain despawn / lose
execute unless score %inferno_despawns in.config matches 0 if predicate incendium:tick/2 if predicate incendium:structure/infernal_altar positioned as @n[type=marker,distance=..64,tag=in.altar] positioned ~ ~-4 ~ unless entity @n[type=player,distance=..25,gamemode=!spectator,predicate=incendium:location/altar_in_bounds] run function incendium:inferno/boss/lose/lose with entity @s data
execute unless score %inferno_despawns in.config matches 0 if predicate incendium:tick/2 unless predicate incendium:structure/infernal_altar positioned as @n[type=marker,distance=..64,tag=in.altar] positioned ~ ~-4 ~ unless entity @n[type=player,distance=..25,gamemode=!spectator] run function incendium:inferno/boss/lose/lose with entity @s data



#################################
#phasing


#intro phase
execute if score @s in.mob_phase_tick matches 0..40 run function incendium:inferno/boss/intro with entity @s data

#phase 1B events (fire bombs attack)
execute if score @s in.mob_phase_tick matches 400..1000 run function incendium:inferno/boss/phase/1b

#at 75% health, summon vex spirits
execute if score @s in.mob_health_percent matches ..750 if entity @s[tag=!in.hovering_inferno_health_75] run function incendium:inferno/boss/summon_mobs/begin
execute if score @s in.mob_health_percent matches ..750 run function incendium:inferno/boss/phase/mobs

# phase 2
#at 50% health
    #phase 2: the inferno becomes more agresive and dangerous
    #opens phase with blaze rod attacks
    execute if score @s in.mob_health_percent matches ..500 if entity @s[tag=!in.hovering_inferno_health_50] run function incendium:inferno/boss/blaze_rod/events/begin
    execute if score @s in.mob_health_percent matches ..500 run function incendium:inferno/boss/phase/2


# end phase
execute unless entity @s[tag=in.hovering_inferno_health_50] if score @s in.mob_phase_tick matches 600.. run scoreboard players set @s in.mob_phase_tick 100
execute if entity @s[tag=in.hovering_inferno_health_50] if score @s in.mob_phase_tick matches 900.. run scoreboard players set @s in.mob_phase_tick 100

###############




#smaller attacks

#quad laser
execute if score @s in.mob_tick matches 100..400 run function incendium:inferno/boss/quad_laser/events with entity @s data
    
    #trigger
    execute if entity @s[tag=!in.hovering_inferno_in_attack] if predicate incendium:chance/0.5_percent run function incendium:inferno/boss/quad_laser/begin

#dash
#execute if score @s in.mob_tick2 matches 500..999 run function incendium:inferno/boss/dash/events

    #trigger
    execute if entity @s[tag=!in.hovering_inferno_in_dash,tag=!in.hovering_inferno_disables_dash] if predicate incendium:chance/1_percent run function incendium:inferno/boss/dash/begin_dash_random with entity @s data

    #if too far from arena, force dash
    $execute if entity @s[tag=!in.hovering_inferno_in_dash,tag=!in.hovering_inferno_disables_dash] if predicate incendium:chance/10_percent if entity @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=16..22] run function incendium:inferno/boss/dash/begin_dash_to_pivot with entity @s data


#######



#chained firework events
execute if score @s in.mob_tick matches 2000..2400 run function incendium:inferno/boss/fire_bomb/events



#ground strike
execute if score @s in.mob_tick matches 3000..3999 run function incendium:inferno/boss/ground_strike/events with entity @s data

    #trigger
    execute if entity @s[tag=!in.hovering_inferno_in_attack] if predicate incendium:chance/0.1 run function incendium:inferno/boss/ground_strike/begin
    
    #trigger - increased chance if player is close
    execute if entity @s[tag=!in.hovering_inferno_in_attack] if entity @p[distance=..8,predicate=!incendium:player/creative_spectator] if predicate incendium:chance/0.05 run function incendium:inferno/boss/ground_strike/begin
    
    #also triggered in: boss/clock_second
    


# death animation
execute if score @s in.mob_tick matches 80000..89999 run function incendium:inferno/boss/death_animation/events with entity @s data
