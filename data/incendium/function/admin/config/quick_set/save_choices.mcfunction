


# group config toggles


$scoreboard players set %inferno_spawn in.config $(inferno_spawn)

$scoreboard players set %config_temp in.config $(spawn_mobs)
execute if score %config_temp in.config matches 1 run function incendium:admin/config/quick_set/spawn_mobs_on
execute if score %config_temp in.config matches 0 run function incendium:admin/config/quick_set/spawn_mobs_off
$scoreboard players set %config_temp in.config $(spawn_items)
execute if score %config_temp in.config matches 1 run function incendium:admin/config/quick_set/spawn_items_on
execute if score %config_temp in.config matches 0 run function incendium:admin/config/quick_set/spawn_items_off
$scoreboard players set %config_temp in.config $(mobAI)
execute if score %config_temp in.config matches 1 run function incendium:admin/config/quick_set/mob_ai_on
execute if score %config_temp in.config matches 0 run function incendium:admin/config/quick_set/mob_ai_off
$scoreboard players set %config_temp in.config $(mob_griefing)
execute if score %config_temp in.config matches 1 run function incendium:admin/config/quick_set/mob_griefing_on
execute if score %config_temp in.config matches 0 run function incendium:admin/config/quick_set/mob_griefing_off



function incendium:admin/config/quick_set/open_config