# summon space to warp all players in radius

execute anchored eyes positioned ^ ^0.5 ^ run summon item_display ~ ~ ~ {Tags:["in.warp_space"],item:{id:"globe_banner_pattern",count:1,components:{enchantment_glint_override:true,custom_model_data: {floats:[1450403]}}}}

# Get original pos data
data modify entity @n[tag=in.warp_space,distance=..50,type=item_display] data.x set from entity @s entered_nether_pos[0]
data modify entity @n[tag=in.warp_space,distance=..50,type=item_display] data.y set from entity @s entered_nether_pos[1]
data modify entity @n[tag=in.warp_space,distance=..50,type=item_display] data.z set from entity @s entered_nether_pos[2]
execute as @n[tag=in.warp_space,distance=..50,type=item_display] at @s run function incendium:item/scroll_of_returning/warp_space/main



