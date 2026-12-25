
execute if score %inferno_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"inferno_spawn"}].options[0].initial set value 1b
execute if score %inferno_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"inferno_spawn"}].options[1].initial set value 1b
