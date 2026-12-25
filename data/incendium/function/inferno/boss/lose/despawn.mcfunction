#> from: incendium:inferno/boss/lose/events



function incendium:inferno/kill_near

particle soul ~ ~1 ~ 5 3 5 .1 40 normal @a[distance=..64]
particle soul_fire_flame ~ ~1 ~ 0 .6 0 .15 10 force @a[distance=..64]
particle soul ~ ~1 ~ 0 .6 0 .1 20 force @a[distance=..64]
particle soul ~ ~1 ~ 0 .6 0 .2 40 force @a[distance=..64]
particle soul ~ ~1 ~ 0 .6 0 .3 30 force @a[distance=..64]

playsound block.beacon.deactivate hostile @a[distance=..32] ~ ~ ~ .5 .7 .2
playsound entity.blaze.ambient hostile @a[distance=..32] ~ ~ ~ 2 .8 .2
playsound entity.blaze.death hostile @a[distance=..32] ~ ~ ~ 2 .8 .2

playsound minecraft:block.trial_spawner.spawn_item_begin hostile @a[distance=..32] ~ ~ ~ 2 .5
playsound minecraft:block.trial_spawner.spawn_item_begin hostile @a[distance=..32] ~ ~ ~ 2 2
playsound minecraft:block.trial_spawner.spawn_item_begin hostile @a[distance=..32] ~ ~ ~ 2 .8

execute positioned as @n[type=marker,distance=..64,tag=in.altar] run summon item_display ~ ~ ~ {item:{id:"minecraft:nether_star",count:1,components:{custom_model_data:{floats:[1450209]}}},interpolation_duration:1,teleport_duration:2,Tags:["in.charm","in.charm_standstill"]}