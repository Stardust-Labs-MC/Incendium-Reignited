
summon interaction ~ ~1.1 ~ {Tags:["in.pylon_trident_interaction","in.pylon_trident"],width:0.75,height:2.9,response:1b}

execute if score %spawnitems_voltaic_trident in.config matches 1 run summon item_display ~ ~2.7 ~ {Tags:["in.pylon_trident","in.pylon_trident_item"],item:{id:trident,components:{custom_model_data:{floats:[1450006]}}},item_display:"head",interpolation_duration:1,teleport_duration:1,start_interpolation:0,transformation:{scale:[1.5f, 1.5f, 1.5f],left_rotation:[0.0f,0.0f,1.0f,0.0f],right_rotation:[0.0f, 0.0f, 0.0f,1.0f],translation:[0.75f, -1.9f, -0.75f]}}
execute if score %spawnitems_voltaic_trident in.config matches 0 run summon item_display ~ ~2.7 ~ {Tags:["in.pylon_trident","in.pylon_trident_item"],item:{id:trident},item_display:"head",interpolation_duration:1,teleport_duration:0,start_interpolation:1,transformation:{scale:[1.5f, 1.5f, 1.5f],left_rotation:[0.0f,0.0f,1.0f,0.0f],right_rotation:[0.0f, 0.0f, 0.0f,1.0f],translation:[0.75f, -1.9f, -0.75f]}}


kill @s[type=minecraft:armor_stand]