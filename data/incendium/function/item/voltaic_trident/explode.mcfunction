# from: function/item/voltiac_trident/main_loop
# @s: amethyst_cluster block entity


# damages in a 4 block range using a macro and the owner from data.owner
data modify storage incendium:temp temp.owner set from entity @s data.owner
execute as @s[tag=in.crystal_top] as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,distance=..4] run function incendium:item/voltaic_trident/explode_effects with storage incendium:temp temp
 
 # very very frightning
function incendium:entity/voltaic/spike_lightning

# sound and visuals
particle minecraft:gust_emitter_large ~ ~1 ~ 0 0 0 1 1 normal @a[distance=..128]
particle minecraft:wax_off ~ ~1 ~ 0 0 0 40 150 normal @a[distance=..128]
particle minecraft:end_rod ~ ~1 ~ 0 0 0 0.75 300 normal @a[distance=..128]
particle minecraft:block{block_state:{id:"amethyst_cluster"}} ~ ~1 ~ 2 2 2 0.1 100 normal @a[distance=..128]
playsound item.trident.thunder player @a[distance=..40] ~ ~ ~ 2 1.2
playsound block.amethyst_cluster.break player @a[distance=..40] ~ ~ ~ 2 0.85
playsound block.glass.break player @a[distance=..40] ~ ~ ~ 2 0.85



# :3
kill @s[tag=in.crystal_top]



