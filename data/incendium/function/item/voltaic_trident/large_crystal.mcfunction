
# grows the small crsytals into large ones

tag @s add in.large
data modify entity @s[tag=in.crystal_top] block_state set value {id:"amethyst_cluster",properties:{facing:"up"}} 
data modify entity @s[tag=in.crystal_bottom] block_state set value {id:"amethyst_cluster",properties:{facing:"down"}} 
data modify entity @s[tag=in.crystal_top] transformation set value {right_rotation:[0.0f, 1.0f, 0.0f, 0.0f],scale:[4f, 4f, 4f],left_rotation:[0.0f, 1.0f, 0.0f, 0.0f],translation:[-2f, 0.0f, -2f]}
data modify entity @s[tag=in.crystal_bottom] transformation set value {right_rotation:[0.0f, 1.0f, 0.0f, 0.0f],scale:[4f, 4f, 4f],left_rotation:[0.0f, 1.0f, 0.0f, 0.0f],translation:[-2f, -3.0f, -2f]}
data modify entity @s[tag=in.crystal_hit_box] height set value 5.5
data modify entity @s[tag=in.crystal_hit_box] width set value 3
tp @s[tag=in.crystal_hit_box] ~ ~-1.75 ~

# audiovisuals
execute as @s[type=block_display] run particle minecraft:block{block_state:{id:"amethyst_cluster"}} ~ ~0.5 ~ 0.5 0.5 0.5 0.1 100 normal @a[distance=..128]
execute as @s[type=block_display] run particle minecraft:wax_off ~ ~1 ~ 0.1 0.1 0.1 20 40 normal @a[distance=..128]
execute as @s[type=block_display] run playsound block.amethyst_block.resonate player @a[distance=..40] ~ ~ ~ 2 0.65
# damages in a 3.5 block range using a macro and the owner from data.owner
data modify storage incendium:temp temp.owner set from entity @s data.owner
execute as @s[tag=in.crystal_top] at @s as @e[type=!#incendium:other,type=!#fall_damage_immune,predicate=!incendium:player/creative_spectator,distance=..3.5] run function incendium:item/voltaic_trident/grow_damage with storage incendium:temp temp
 
