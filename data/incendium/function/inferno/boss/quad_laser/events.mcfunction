#> from: incendium:inferno/boss/a_main_boss_events, incendium:inferno/boss/quad_laser/begin


scoreboard players add @s in.mob_tick 1


# CONTINUE unless variants
execute if score @s in.mob_tick matches 140 unless entity @s[tag=in.hovering_inferno_in_quad_laser_variant] run scoreboard players set @s in.mob_tick 240
execute if score @s in.mob_tick matches 160 if entity @s[tag=in.hovering_inferno_in_quad_laser_variant] run scoreboard players set @s in.mob_tick 240

#teleport downward to make sure on ground in arena
execute unless score @s in.mob_tick matches 300.. unless entity @s[tag=in.hovering_inferno_detected_player_above] if block ~ ~-.4 ~ #incendium:permeable run tp @s ~ ~-.2 ~

#UNLESS THERES AN ELYTRA PERSON in that case lets go up and attac
execute if score @s in.mob_tick matches 240.. if entity @s[tag=in.hovering_inferno_detected_player_above] if block ~ ~.2 ~ #incendium:permeable run tp @s ~ ~.2 ~

execute if score @s in.mob_tick matches 239..250 unless entity @s[tag=in.hovering_inferno_detected_player_above] positioned ~-13 ~5 ~-13 if entity @p[distance=..32,dy=8,dz=26,dx=26,predicate=!incendium:player/creative_spectator] run tag @s add in.hovering_inferno_detected_player_above





#####

tag @s add in.hovering_inferno_disables_dash
tag @s add in.hovering_inferno_in_attack


####

#spin
$execute if score @s in.mob_tick matches 100..105 as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run rotate @s ~4 ~
$execute if score @s in.mob_tick matches 106..114 as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run rotate @s ~16 ~
$execute if score @s in.mob_tick matches 115..119 as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run rotate @s ~8 ~

$execute if score @s in.mob_tick matches 120..122 as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run rotate @s ~4 ~

# preview/telegraph lasers with "electric_spark"

    #electric spark preview / indicator
    $execute unless entity @s[tag=in.hovering_inferno_in_quad_laser_variant] if score @s in.mob_tick matches 122 at @e[distance=..3,type=item_display,tag=in.shield,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),limit=4] rotated ~ 0 positioned ~ ~0.250 ~ run function incendium:inferno/boss/quad_laser/lasers_preview_start
    $execute if entity @s[tag=in.hovering_inferno_in_quad_laser_variant] if score @s in.mob_tick matches 122 at @e[distance=..3,type=item_display,tag=in.shield,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),limit=4] rotated ~ 0 positioned ~ ~0.250 ~ run function incendium:inferno/boss/quad_laser/variant/lasers_preview_start

    #freeze shield rotation during preview
    execute if score @s in.mob_tick matches 124.. run tag @s add in.pivot_freeze
$execute unless score @s in.mob_exist_time matches ..10 unless entity @s[tag=in.hovering_inferno_in_quad_laser_variant] if score @s in.mob_tick matches 240.. as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run rotate @s ~2 ~
$execute if score @s in.mob_exist_time matches ..10 unless entity @s[tag=in.hovering_inferno_in_quad_laser_variant] if score @s in.mob_tick matches 240.. as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run rotate @s ~1.5 ~
$execute if entity @s[tag=in.hovering_inferno_in_quad_laser_variant] if score @s in.mob_tick matches 240.. as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run rotate @s ~1 ~



### shoot lasers ### ===========================================

    #change shield texture
    $execute if score @s in.mob_tick matches 240 as @e[distance=..10,type=item_display,tag=in.shield,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),limit=4] run function incendium:inferno/boss/quad_laser/shield_transfrom

    #shoot
    $execute unless entity @s[tag=in.hovering_inferno_in_quad_laser_variant] if predicate incendium:tick/2 if score @s in.mob_tick matches 240..300 at @e[distance=..3,type=item_display,tag=in.shield,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),limit=4] rotated ~ 0 positioned ~ ~0.250 ~ run function incendium:inferno/boss/quad_laser/lasers_start
    $execute if entity @s[tag=in.hovering_inferno_in_quad_laser_variant] if score @s in.mob_tick matches 240..300 at @e[distance=..3,type=item_display,tag=in.shield,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),limit=4] rotated ~ 0 positioned ~ ~0.250 ~ run function incendium:inferno/boss/quad_laser/variant/lasers_start
    
    

#sound
    execute if score @s in.mob_tick matches 239..300 if predicate incendium:tick/5 run playsound entity.generic.burn hostile @a[distance=..64] ~ ~ ~ 3 1.5 0.4
    execute if score @s in.mob_tick matches 239..300 if predicate incendium:tick/2 run playsound block.respawn_anchor.deplete hostile @a[distance=..64] ~ ~ ~ 3 2 0.1

#



#stay in position
execute if score @s in.mob_tick matches 240..274 run data modify entity @s NoAI set value 1b
    
effect give @s slowness 3 1 true

#end 


execute unless entity @s[tag=in.hovering_inferno_in_quad_laser_variant] unless entity @s[tag=in.hovering_inferno_detected_player_above] if score @s in.mob_tick matches 275 run function incendium:inferno/boss/quad_laser/end with entity @s data
execute if score @s in.mob_tick matches 295 run function incendium:inferno/boss/quad_laser/end with entity @s data

### FIRESTORM BONUS

execute if score @s in.mob_tick matches 305.. run particle flame ~ ~1 ~ 0 0 0 .3 10 force @a[distance=..64]
execute if score @s in.mob_tick matches 305 rotated ~20 ~ run function incendium:inferno/boss/quad_laser/firestorm_preview
execute if score @s in.mob_tick matches 305 rotated ~20 ~ run data modify entity @s NoAI set value 1b
execute if score @s in.mob_tick matches 320 rotated ~20 ~ run function incendium:inferno/boss/quad_laser/firestorm
execute if score @s in.mob_tick matches 320 run function incendium:inferno/boss/quad_laser/end with entity @s data