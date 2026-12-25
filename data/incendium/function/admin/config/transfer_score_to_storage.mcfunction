
# MACROS CAN ONLY TRANSFER NBT DATA so scores are converted to nbt data
# also the dialog requires the data being "true" or "false"
# apologies catter rei on reading unfortunately dialogs are annoying lol

# ai toggles
execute if score %castleAI in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"castleAI"}].options[1].initial set value true
execute if score %castleAI in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"castleAI"}].options[1].initial set value false
execute if score %pipelineAI in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"pipelineAI"}].options[1].initial set value true
execute if score %pipelineAI in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"pipelineAI"}].options[1].initial set value false
execute if score %reactorAI in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"reactorAI"}].options[1].initial set value true
execute if score %reactorAI in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"reactorAI"}].options[1].initial set value false
execute if score %piglin_villageAI in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"piglin_villageAI"}].options[1].initial set value true
execute if score %piglin_villageAI in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"piglin_villageAI"}].options[1].initial set value false
execute if score %dune_blazeAI in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"dune_blazeAI"}].options[1].initial set value true
execute if score %dune_blazeAI in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"dune_blazeAI"}].options[1].initial set value false
execute if score %pyre_ghastlingAI in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"pyre_ghastlingAI"}].options[1].initial set value true
execute if score %pyre_ghastlingAI in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"pyre_ghastlingAI"}].options[1].initial set value false
execute if score %toxic_slimeAI in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"toxic_slimeAI"}].options[1].initial set value true
execute if score %toxic_slimeAI in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"toxic_slimeAI"}].options[1].initial set value false

# griefing toggles
execute if score %knightgriefing in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"knightgriefing"}].options[1].initial set value true
execute if score %knightgriefing in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"knightgriefing"}].options[1].initial set value false
execute if score %pyrogriefing in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"pyrogriefing"}].options[1].initial set value true
execute if score %pyrogriefing in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"pyrogriefing"}].options[1].initial set value false
execute if score %blacksmithgriefing in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"blacksmithgriefing"}].options[1].initial set value true
execute if score %blacksmithgriefing in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"blacksmithgriefing"}].options[1].initial set value false

# custom mob spawn toggles
# ai toggles
execute if score %castle_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"castle_spawn"}].options[1].initial set value true
execute if score %castle_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"castle_spawn"}].options[1].initial set value false
execute if score %sanctum_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"sanctum_spawn"}].options[1].initial set value true
execute if score %sanctum_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"sanctum_spawn"}].options[1].initial set value false
execute if score %pipeline_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"pipeline_spawn"}].options[1].initial set value true
execute if score %pipeline_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"pipeline_spawn"}].options[1].initial set value false
execute if score %piglin_village_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"piglin_village_spawn"}].options[1].initial set value true
execute if score %piglin_village_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"piglin_village_spawn"}].options[1].initial set value false
execute if score %kitchen_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"kitchen_spawn"}].options[1].initial set value true
execute if score %kitchen_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"kitchen_spawn"}].options[1].initial set value false
execute if score %reactor_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"reactor_spawn"}].options[1].initial set value true
execute if score %reactor_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"reactor_spawn"}].options[1].initial set value false
execute if score %voltaic_pylon_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"voltaic_pylon_spawn"}].options[1].initial set value true
execute if score %voltaic_pylon_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"voltaic_pylon_spawn"}].options[1].initial set value false
execute if score %withered_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"withered_spawn"}].options[1].initial set value true
execute if score %withered_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"withered_spawn"}].options[1].initial set value false
execute if score %toxic_slime_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"toxic_slime_spawn"}].options[1].initial set value true
execute if score %toxic_slime_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"toxic_slime_spawn"}].options[1].initial set value false
execute if score %dune_blaze_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"dune_blaze_spawn"}].options[1].initial set value true
execute if score %dune_blaze_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"dune_blaze_spawn"}].options[1].initial set value false
execute if score %spirit_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spirit_spawn"}].options[1].initial set value true
execute if score %spirit_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spirit_spawn"}].options[1].initial set value false
execute if score %pyre_ghastling_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"pyre_ghastling_spawn"}].options[1].initial set value true
execute if score %pyre_ghastling_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"pyre_ghastling_spawn"}].options[1].initial set value false
execute if score %warped_wither_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"warped_wither_spawn"}].options[1].initial set value true
execute if score %warped_wither_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"warped_wither_spawn"}].options[1].initial set value false
execute if score %inferno_spawn in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"inferno_spawn"}].options[1].initial set value true
execute if score %inferno_spawn in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"inferno_spawn"}].options[1].initial set value false


# custom item toggles
execute if score %spawnitems_blazing_hatchet in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_blazing_hatchet"}].options[1].initial set value true
execute if score %spawnitems_blazing_hatchet in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_blazing_hatchet"}].options[1].initial set value false
execute if score %spawnitems_cake_batter in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_cake_batter"}].options[1].initial set value true
execute if score %spawnitems_cake_batter in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_cake_batter"}].options[1].initial set value false
execute if score %spawnitems_permafrost_pike in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_permafrost_pike"}].options[1].initial set value true
execute if score %spawnitems_permafrost_pike in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_permafrost_pike"}].options[1].initial set value false
execute if score %spawnitems_daybreaker in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_daybreaker"}].options[1].initial set value true
execute if score %spawnitems_daybreaker in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_daybreaker"}].options[1].initial set value false
execute if score %spawnitems_dawnlight_spear in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_dawnlight_spear"}].options[1].initial set value true
execute if score %spawnitems_dawnlight_spear in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_dawnlight_spear"}].options[1].initial set value false
execute if score %spawnitems_firestorm in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_firestorm"}].options[1].initial set value true
execute if score %spawnitems_firestorm in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_firestorm"}].options[1].initial set value false
execute if score %spawnitems_greatsword_of_sacrifice in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_greatsword_of_sacrifice"}].options[1].initial set value true
execute if score %spawnitems_greatsword_of_sacrifice in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_greatsword_of_sacrifice"}].options[1].initial set value false
execute if score %spawnitems_hazmat_suit in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_hazmat_suit"}].options[1].initial set value true
execute if score %spawnitems_hazmat_suit in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_hazmat_suit"}].options[1].initial set value false
execute if score %spawnitems_hefty_pickaxe in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_hefty_pickaxe"}].options[1].initial set value true
execute if score %spawnitems_hefty_pickaxe in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_hefty_pickaxe"}].options[1].initial set value false
execute if score %spawnitems_holy_wrath in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_holy_wrath"}].options[1].initial set value true
execute if score %spawnitems_holy_wrath in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_holy_wrath"}].options[1].initial set value false
execute if score %spawnitems_infernal_wings in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_infernal_wings"}].options[1].initial set value true
execute if score %spawnitems_infernal_wings in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_infernal_wings"}].options[1].initial set value false
execute if score %spawnitems_piglin_slayer in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_piglin_slayer"}].options[1].initial set value true
execute if score %spawnitems_piglin_slayer in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_piglin_slayer"}].options[1].initial set value false
execute if score %spawnitems_prismatic_shield in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_prismatic_shield"}].options[1].initial set value true
execute if score %spawnitems_prismatic_shield in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_prismatic_shield"}].options[1].initial set value false
execute if score %spawnitems_radiation_shield in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_radiation_shield"}].options[1].initial set value true
execute if score %spawnitems_radiation_shield in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_radiation_shield"}].options[1].initial set value false
execute if score %spawnitems_ragnarok in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_ragnarok"}].options[1].initial set value true
execute if score %spawnitems_ragnarok in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_ragnarok"}].options[1].initial set value false
execute if score %spawnitems_restless_nature in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_restless_nature"}].options[1].initial set value true
execute if score %spawnitems_restless_nature in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_restless_nature"}].options[1].initial set value false
execute if score %spawnitems_scarlet_rapier in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_scarlet_rapier"}].options[1].initial set value true
execute if score %spawnitems_scarlet_rapier in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_scarlet_rapier"}].options[1].initial set value false
execute if score %spawnitems_scouts_battle_helm in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_scouts_battle_helm"}].options[1].initial set value true
execute if score %spawnitems_scouts_battle_helm in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_scouts_battle_helm"}].options[1].initial set value false
execute if score %spawnitems_scroll_of_returning in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_scroll_of_returning"}].options[1].initial set value true
execute if score %spawnitems_scroll_of_returning in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_scroll_of_returning"}].options[1].initial set value false
execute if score %spawnitems_sentrys_wrath in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_sentrys_wrath"}].options[1].initial set value true
execute if score %spawnitems_sentrys_wrath in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_sentrys_wrath"}].options[1].initial set value false
execute if score %spawnitems_spites_echo in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_spites_echo"}].options[1].initial set value true
execute if score %spawnitems_spites_echo in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_spites_echo"}].options[1].initial set value false
execute if score %spawnitems_torch_of_lunacy in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_torch_of_lunacy"}].options[1].initial set value true
execute if score %spawnitems_torch_of_lunacy in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_torch_of_lunacy"}].options[1].initial set value false
execute if score %spawnitems_trailblazer in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_trailblazer"}].options[1].initial set value true
execute if score %spawnitems_trailblazer in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_trailblazer"}].options[1].initial set value false
execute if score %spawnitems_unstable_powder in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_unstable_powder"}].options[1].initial set value true
execute if score %spawnitems_unstable_powder in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_unstable_powder"}].options[1].initial set value false
execute if score %spawnitems_voltaic_trident in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_voltaic_trident"}].options[1].initial set value true
execute if score %spawnitems_voltaic_trident in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_voltaic_trident"}].options[1].initial set value false
execute if score %spawnitems_warping_witherblade in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_warping_witherblade"}].options[1].initial set value true
execute if score %spawnitems_warping_witherblade in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_warping_witherblade"}].options[1].initial set value false
execute if score %spawnitems_withersbane in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_withersbane"}].options[1].initial set value true
execute if score %spawnitems_withersbane in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_withersbane"}].options[1].initial set value false
execute if score %spawnitems_multiplex in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_multiplex"}].options[1].initial set value true
execute if score %spawnitems_multiplex in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_multiplex"}].options[1].initial set value false
execute if score %spawnitems_warrens_crest in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_warrens_crest"}].options[1].initial set value true
execute if score %spawnitems_warrens_crest in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_warrens_crest"}].options[1].initial set value false
execute if score %spawnitems_alchemists_touch in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_alchemists_touch"}].options[1].initial set value true
execute if score %spawnitems_alchemists_touch in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_alchemists_touch"}].options[1].initial set value false
execute if score %spawnitems_custom_potions in.config matches 1 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_custom_potions"}].options[1].initial set value true
execute if score %spawnitems_custom_potions in.config matches 0 run data modify storage incendium:storage config_display.dialog.inputs[{key:"spawnitems_custom_potions"}].options[1].initial set value false

