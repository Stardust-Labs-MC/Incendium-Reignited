# loops the code at active targets
execute as @e[tag=in.unstable_powder,type=lingering_potion] run execute at @s run function incendium:item/unstable_powder/main


execute as @e[predicate=incendium:is/unstable_powder,type=area_effect_cloud] at @s run function incendium:item/unstable_powder/explode
