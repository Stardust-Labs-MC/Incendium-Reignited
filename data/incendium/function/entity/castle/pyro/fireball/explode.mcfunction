# from: .shot/find
# @s: marker


kill @s[type=marker,tag=in.pyro_fireball]

execute as @e[type=!#incendium:other,tag=!in.castle,tag=!in.pyro,predicate=incendium:player/gamemode_living,distance=..3] at @s run function incendium:entity/castle/pyro/fireball/explode_hit
execute at @s as @n[tag=in.pyro_fireball_user,distance=..30,type=piglin] run tag @s remove in.pyro_fireball_user

particle minecraft:flame ~ ~1 ~ 0 0 0 0.8 200 normal @a[distance=..128]
particle minecraft:trial_spawner_detection ~ ~1 ~ 0 0 0 0.3 100 normal @a[distance=..128]
particle minecraft:wax_on ~ ~1 ~ 0 0 0 50 100 normal @a[distance=..128]
particle minecraft:lava ~ ~1 ~ 0.6 0.6 0.6 100 60 normal @a[distance=..128]


playsound entity.dragon_fireball.explode hostile @a[distance=..40] ~ ~ ~ 2 0.65

schedule function incendium:entity/castle/pyro/fireball/loop 1t replace
execute positioned ~ ~0.2 ~ align y unless block ~ ~-0.5 ~ #air run return run summon area_effect_cloud ~ ~ ~ {custom_particle:{type:small_flame},Radius:2.5f,RadiusPerTick:0.025f,Duration:50,Tags:[in.pyro_lava_floor]}
execute positioned ~ ~-0.5 ~ align y unless block ~ ~-0.5 ~ #air run return run summon area_effect_cloud ~ ~ ~ {custom_particle:{type:small_flame},Radius:2.5f,RadiusPerTick:0.025f,Duration:50,Tags:[in.pyro_lava_floor]}
execute positioned ~ ~-0.9 ~ align y unless block ~ ~-0.5 ~ #air run return run summon area_effect_cloud ~ ~ ~ {custom_particle:{type:small_flame},Radius:2.5f,RadiusPerTick:0.025f,Duration:50,Tags:[in.pyro_lava_floor]}
execute positioned ~ ~-1.3 ~ align y unless block ~ ~-0.5 ~ #air run return run summon area_effect_cloud ~ ~ ~ {custom_particle:{type:small_flame},Radius:2.5f,RadiusPerTick:0.025f,Duration:50,Tags:[in.pyro_lava_floor]}
execute positioned ~ ~-1.6 ~ align y unless block ~ ~-0.5 ~ #air run return run summon area_effect_cloud ~ ~ ~ {custom_particle:{type:small_flame},Radius:2.5f,RadiusPerTick:0.025f,Duration:50,Tags:[in.pyro_lava_floor]}
execute positioned ~ ~-2 ~ align y unless block ~ ~-0.5 ~ #air run summon area_effect_cloud ~ ~ ~ {custom_particle:{type:small_flame},Radius:2.5f,RadiusPerTick:0.025f,Duration:50,Tags:[in.pyro_lava_floor]}
