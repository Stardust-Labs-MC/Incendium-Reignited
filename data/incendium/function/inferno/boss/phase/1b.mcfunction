#> from: incendium:inferno/boss/a_main_boss_events



#the part of phase 1 that cycles throwing fire bombs and just dancing around


execute if entity @s[tag=!in.hovering_inferno_in_attack] if score @s in.mob_phase_tick matches 400..460 run function incendium:inferno/boss/fire_bomb/begin


#############
