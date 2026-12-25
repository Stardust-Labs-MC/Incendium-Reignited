

# summon a marker to grab the pos
summon marker ~ ~ ~ {Tags:[in.ray_marker]}


execute as @n[tag=in.ray_marker,distance=..3,type=marker] at @s run function incendium:item/dawnlight_spear/ray/end_marker
