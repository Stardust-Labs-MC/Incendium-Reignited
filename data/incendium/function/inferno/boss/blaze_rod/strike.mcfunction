

function incendium:inferno/boss/damage_math {current_attack_damage:20}
execute as @e[distance=..4,type=!#incendium:other,predicate=!incendium:player/creative_spectator,tag=!in.hovering_inferno] run function incendium:inferno/boss/damage with storage incendium:temp temp



summon falling_block ~ ~ ~ {BlockState:{id:fire}}

particle explosion ~ ~1.5 ~ 1 1 1 0 2 force @a[distance=..128]

particle explosion ~ ~.5 ~ 0 0 0 0 1 force @a[distance=..128]

particle lava ~ ~ ~ 1 1 1 1 25 normal @a[distance=..32]

playsound entity.generic.burn hostile @a[distance=..32] ~ ~ ~ 2 1.8
playsound entity.generic.explode hostile @a[distance=..32] ~ ~ ~ 1.5 1.8

playsound entity.blaze.hurt hostile @a[distance=..32] ~ ~ ~ 2 1.2

playsound block.glass.break hostile @a[distance=..32] ~ ~ ~ 2 2


particle trial_spawner_detection ~ ~1 ~ .3 1 .3 .05 5 normal @a[distance=..20]
particle trial_spawner_detection ~ ~ ~ .3 .3 .3 .05 15 normal @a[distance=..20]

#function incendium:inferno/boss/blaze_rod/fire_circle

summon firework_rocket ~ ~ ~ {Life:99,LifeTime:-1,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"small_ball",colors:[I;16735242,14363666,16751882,16751170]}]}}},Tags:["in.inferno_firework"]}

kill @s