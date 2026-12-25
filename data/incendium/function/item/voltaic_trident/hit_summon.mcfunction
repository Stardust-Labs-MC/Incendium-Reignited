# results from trident making contact with blocks

execute on origin as @s[tag=!in.UUID_checked] run function incendium:entity/uuid_tag/start

# summon the top and bottem of the amethyst cluster block entity
summon block_display ~ ~-0.15 ~ {Tags:["in.voltaic_crystal","in.crystal_top"],block_state:{id:"medium_amethyst_bud",properties:{facing:"up"}},brightness:{block:15,sky:15},interpolation_duration:15,teleport_duration:15,start_interpolation:0,transformation:{right_rotation:[0.0f, 1.0f, 0.0f, 0.0f],scale:[1f, 1f, 1f],left_rotation:[0.0f, 1.0f, 0.0f, 0.0f],translation:[-0.5f, 0.0f, -0.5f]}}
summon block_display ~ ~-1.15 ~ {Tags:["in.voltaic_crystal","in.crystal_bottom"],block_state:{id:"medium_amethyst_bud",properties:{facing:"down"}},brightness:{block:15,sky:15},interpolation_duration:15,teleport_duration:15,start_interpolation:0,transformation:{right_rotation:[0.0f, 1.0f, 0.0f, 0.0f],scale:[1f, 1f, 1f],left_rotation:[0.0f, 1.0f, 0.0f, 0.0f],translation:[-0.5f, 0.0f, -0.5f]}}
summon interaction ~ ~-1 ~ {width:1,height:2,Tags:["in.voltaic_crystal","in.crystal_hit_box"]}

# grab the owner from the trident and shove it in the block entity for later then init the crystal
tag @s add in.self
execute on origin run tag @s add in.self
execute as @e[type=#incendium:crytsal_parts,tag=in.voltaic_crystal,tag=!in.checked,distance=..8] at @s run function incendium:item/voltaic_trident/init_crystal
execute on origin run tag @s remove in.self
tag @s remove in.self


