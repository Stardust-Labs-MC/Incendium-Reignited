
summon interaction ~ ~ ~ {Tags:["in.dawnlight_interaction","in.dawnlight"],width:0.9,height:1.8,response:1b}

execute if score %spawnitems_dawnlight_spear in.config matches 1 run summon item_display ~ ~ ~ {Tags:["in.dawnlight","in.dawnlight_item"],item:{id:iron_spear,components:{custom_model_data:{floats:[1450009]},enchantment_glint_override:true}},interpolation_duration:1,teleport_duration:0,start_interpolation:1,transformation:{scale:[1.5f, 1.5f, 1.5f],left_rotation:[0.0f,0.0f,1.0f,0.0f],right_rotation:[0.5f, 0.55f, 0.5f,1f],translation:[0f, 0.75f, 0f]}}
execute if score %spawnitems_dawnlight_spear in.config matches 0 run summon item_display ~ ~ ~ {Tags:["in.dawnlight","in.dawnlight_item"],item:{id:iron_spear,components:{enchantment_glint_override:true}},interpolation_duration:1,teleport_duration:0,start_interpolation:1,transformation:{scale:[1.5f, 1.5f, 1.5f],left_rotation:[0.0f,0.0f,1.0f,0.0f],right_rotation:[0.5f, 0.55f, 0.5f,1f],translation:[0f, 0.75f, 0f]}}


kill @s[type=minecraft:armor_stand]