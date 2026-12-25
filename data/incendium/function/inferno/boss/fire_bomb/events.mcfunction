#> from: incendium:inferno/boss/a_main_boss_events
scoreboard players add @s in.mob_tick 1

tag @s add in.hovering_inferno_in_attack
tag @s add in.hovering_inferno_disables_dash

execute if score @s in.mob_tick matches 2010 run function incendium:inferno/boss/dash/begin_dash_backwards

######## ATTACK LOOP ########

execute if score @s in.mob_tick matches 2020 run function incendium:inferno/boss/fire_bomb/indicate_sound

execute if score @s in.mob_tick matches 2038 run function incendium:inferno/boss/fire_bomb/summon with entity @s data

#############################

#add loop
execute if score @s in.mob_tick matches 2038 run scoreboard players add @s in.mob_event_count 1

#after 5 loops, end
execute if score @s[tag=!in.hovering_inferno_health_50] in.mob_tick matches 2038 if score @s in.mob_event_count matches 5.. run function incendium:inferno/boss/fire_bomb/end

#IF at half health or lower
    #after 7 loops, end
    execute if score @s[tag=in.hovering_inferno_health_50] in.mob_tick matches 2038 if score @s in.mob_event_count matches 7.. run function incendium:inferno/boss/fire_bomb/end

#loop
execute if score @s in.mob_tick matches 2042 run scoreboard players set @s in.mob_tick 2019
    
    # at half health, loop is slightly faster
    execute if score @s[tag=in.hovering_inferno_health_50] in.mob_tick matches 2038 run scoreboard players set @s in.mob_tick 2019
    


