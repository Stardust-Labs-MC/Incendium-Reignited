
################################


$execute store result entity @s data.temp_posx double 0.1 run random value -$(tp_distance)..$(tp_distance)
$execute store result entity @s data.temp_posz double 0.1 run random value -$(tp_distance)..$(tp_distance)
data modify entity @s data.temp_posy set value 0

#say s

$execute store result entity @s data.temp_posy double 0.1 run random value 0..$(temp_posy)

#$data modify entity @n[type=marker,tag=in.pivot,distance=..128,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] data set from entity @s data

$execute positioned as @n[type=marker,tag=in.pivot,distance=..128,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] positioned ~ ~-3 ~ run function incendium:inferno/boss/return_to_center/random_arena_teleport_macro with entity @s data


playsound block.amethyst_cluster.step hostile @a[distance=..32] ~ ~ ~ 2 1