

data modify entity @s data.tp_distance set value 140
data modify entity @s data.temp_posy set value 1

function incendium:inferno/boss/return_to_center/random_arena_teleport with entity @s data
function incendium:inferno/boss/quad_laser/begin

execute at @s if block ~ ~-1 ~ #incendium:permeable unless entity @s[tag=in.hovering_inferno_detected_player_above] run tp @s ~ ~-1 ~
execute at @s if block ~ ~-1 ~ #incendium:permeable unless entity @s[tag=in.hovering_inferno_detected_player_above] run tp @s ~ ~-1 ~
execute at @s if block ~ ~-1 ~ #incendium:permeable unless entity @s[tag=in.hovering_inferno_detected_player_above] run tp @s ~ ~-1 ~
execute at @s if block ~ ~-.5 ~ #incendium:permeable unless entity @s[tag=in.hovering_inferno_detected_player_above] run tp @s ~ ~-.5 ~


playsound minecraft:event.mob_effect.trial_omen hostile @a[distance=..128] ~ ~ ~ 111 1.5

scoreboard players set @s in.mob_tick 300