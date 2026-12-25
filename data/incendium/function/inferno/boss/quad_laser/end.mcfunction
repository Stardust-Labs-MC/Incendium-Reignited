

tag @s remove in.hovering_inferno_in_attack
tag @s remove in.hovering_inferno_disables_dash

tag @s remove in.pivot_freeze

scoreboard players set @s in.mob_tick 41


data modify entity @s NoAI set value 0b


execute if entity @s[tag=in.hovering_inferno_in_quad_laser_variant_occured] run tag @s remove in.hovering_inferno_in_quad_laser_variant

#
execute if entity @s[tag=in.hovering_inferno_health_50] if score @s in.mob_event_count matches 1 if predicate incendium:chance/75_percent run function incendium:inferno/boss/quad_laser/begin_2x

scoreboard players set @s in.mob_event_count 0


tag @s remove in.pivot_freeze
tag @s remove in.hovering_inferno_detected_player_above

#variant?
#execute if predicate incendium:chance/25_percent if entity @s[tag=!in.hovering_inferno_in_quad_laser_variant_occured,tag=in.hovering_inferno_health_50] run function incendium:inferno/boss/quad_laser/variant/begin


$execute as @e[distance=..10,type=item_display,tag=in.shield,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),limit=4] run function incendium:inferno/boss/quad_laser/shield_revert
