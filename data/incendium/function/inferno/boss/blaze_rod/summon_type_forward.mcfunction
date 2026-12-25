

$summon item_display ~ ~ ~ {item:{id:"minecraft:blaze_rod",count:1},Tags:["in.inferno_entity","in.inferno_blaze_rod","in.inferno_blaze_rod_forward","in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)"],teleport_duration:2,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,-0.382f,0.924f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.5000f,1.5000f,1.5000f]}}

execute as @n[type=item_display,tag=in.inferno_blaze_rod,tag=!in.checked,distance=..1,tag=in.inferno_blaze_rod_forward] run rotate @s ~ 0

scoreboard players set @n[type=item_display,tag=in.inferno_blaze_rod,tag=!in.checked,distance=..1] in.mob_tick -20

execute as @n[type=item_display,tag=in.inferno_blaze_rod,tag=!in.checked,distance=..1] at @s run function incendium:inferno/boss/inferno_entity_init

###########

#modify time based on set macro value in events/summon_at_shields
execute as @n[type=blaze,tag=in.hovering_inferno,tag=in.inferno_blaze_rod_modified] store result score @n[type=item_display,tag=in.inferno_blaze_rod,distance=..1] in.mob_tick run scoreboard players get @s in.mob_event_count

