playsound entity.ender_eye.launch player @a[distance=..32] ~ ~ ~ 1 1
particle minecraft:trial_spawner_detection ~ ~ ~ 1.5 1.5 1.5 0 50 normal @a[distance=..128]
playsound block.trial_spawner.spawn_item_begin player @a[distance=..32] ~ ~ ~ 1 1.2


execute anchored eyes positioned ^ ^ ^1 run summon item_display ~ ~ ~ {item:{id:"minecraft:nether_star",count:1,components:{custom_model_data:{floats:[1450209]}}},interpolation_duration:1,teleport_duration:2,Tags:["in.charm"]}
execute anchored eyes positioned ^ ^ ^1 run particle minecraft:ominous_spawning ~ ~ ~ .3 .3 .3 0.2 3 normal @a[distance=..128]

data modify entity @n[type=marker,tag=in.altar,distance=..24] Rotation set from entity @s Rotation

