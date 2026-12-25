scoreboard players set %config_temp in.config 2

execute if score %knightgriefing in.config matches 0 if score %pyrogriefing in.config matches 0 if score %blacksmithgriefing in.config matches 0 run scoreboard players set %config_temp in.config 0

execute if score %knightgriefing in.config matches 1 if score %pyrogriefing in.config matches 1 if score %blacksmithgriefing in.config matches 1 run scoreboard players set %config_temp in.config 1

execute if score %config_temp in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"mob_griefing"}].options[0].initial set value 1b
execute if score %config_temp in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"mob_griefing"}].options[1].initial set value 1b
execute if score %config_temp in.config matches 2 run data modify storage incendium:storage config_display.dialog.inputs[{key:"mob_griefing"}].options[2].initial set value 1b
execute if score %config_temp in.config matches 2 run data modify storage incendium:storage config_display.dialog.inputs[{key:"mob_griefing"}].options append value {id:"2",display:[{"translate":"incendium.config.mixed","fallback":"(Mixed)","color":"yellow"}," ",{"translate":"incendium.config.keep_as_is","fallback":"Keep as is","color":"gold"}],initial:1b}