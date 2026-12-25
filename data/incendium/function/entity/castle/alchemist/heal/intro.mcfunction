
execute if score @s in.mob_tick matches 1 run data modify entity @s equipment.mainhand set value {id:splash_potion,count:1,components:{"minecraft:potion_contents":{custom_effects:[{id:"minecraft:regeneration",amplifier:0,duration:1}]}}}
execute if score @s in.mob_tick matches 1 run playsound entity.evoker.prepare_summon hostile @a[distance=..32] ~ ~ ~ 1.2 1.2
execute if score @s in.mob_tick matches 1..6 run particle trial_spawner_detection_ominous ~ ~1 ~ 3 1.5 3 .05 4 normal @a[distance=..128]


execute if score @s in.mob_tick matches 21 run swing @s mainhand
execute if score @s in.mob_tick matches 21 run data remove entity @s equipment.mainhand
execute if score @s in.mob_tick matches 21 at @s run summon splash_potion ~ ~1 ~ {Item:{id:"minecraft:splash_potion",count:1,components:{"minecraft:potion_contents":{custom_effects:[{id:"minecraft:regeneration",amplifier:0,duration:1}]}}}}


execute if score @s in.mob_tick matches 30 run playsound entity.illusioner.cast_spell hostile @a[distance=..32] ~ ~ ~ 1.2 1.2
execute if score @s in.mob_tick matches 30 run particle heart ~ ~1 ~ 3 1.5 3 .05 10 normal @a[distance=..128]

execute if score @s in.mob_tick matches 30 at @e[type=#incendium:piglins,tag=in.castle,distance=..8] run particle entity_effect{color:[1.000,0.388,1.000,1.00]} ~ ~1 ~ .3 .5 .3 1 12 normal @a[distance=..128]
