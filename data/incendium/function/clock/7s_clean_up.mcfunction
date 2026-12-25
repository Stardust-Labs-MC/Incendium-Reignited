# clock: 7s

schedule function incendium:clock/7s_clean_up 7s replace


# as castle center
execute as @e[tag=in.castle_center,tag=!in.castle_center_conquered,type=marker] at @s if entity @p[distance=..128] run function incendium:entity/castle/center_tower/main


execute if entity @e[tag=in.sentrys_wrath,tag=in.checked,type=marker,limit=1] run schedule function incendium:item/sentrys_wrath/shot/loop 2t replace
execute if entity @e[tag=in.voltaic_crystal,type=block_display,limit=1] run execute run schedule function incendium:item/voltaic_trident/loop 10t replace
execute if entity @e[tag=in.trailblazer_arrow,type=spectral_arrow,limit=1] run execute run schedule function incendium:item/trailblazer/arrow_loop 2t replace
execute as @e[tag=in.castle,tag=!in.checked,type=piglin] run execute at @s run function incendium:entity/init
execute as @e[tag=in.village_piglin,tag=!in.checked,type=piglin] at @s run function incendium:entity/init
execute as @e[tag=in.warp_space,type=item_display] run execute at @s run function incendium:item/scroll_of_returning/warp_space/main
execute if entity @e[tag=in.prismatic_item,tag=in.checked,type=item_display,limit=1] run schedule function incendium:item/prismatic_shield/prismatic_vault/loop 1t replace
execute as @e[tag=in.charm,tag=in.checked,type=item_display] run function incendium:inferno/spawning/nether_star/entity_active


execute as @e[tag=in.placed_daybreaker_frame,type=glow_item_frame] at @s run function incendium:entity/placed_weapon/daybreaker/init
execute as @e[tag=in.placed_multiplex_frame,type=glow_item_frame] at @s run function incendium:entity/placed_weapon/multiplex/init


 # finds and triggers unstable powder
execute as @e[predicate=incendium:is/unstable_powder,type=area_effect_cloud] at @s run function incendium:item/unstable_powder/explode



# hides bossbar if no hovering inferno exists
function incendium:inferno/clear_bossbars