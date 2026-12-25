#> from: incendium:inferno/boss/fire_bomb/marker

function incendium:inferno/boss/damage_math {current_attack_damage:16}
execute as @e[distance=..4,type=!#incendium:other,predicate=!incendium:player/creative_spectator,tag=!in.hovering_inferno] run function incendium:inferno/boss/damage_blockable with storage incendium:temp temp

summon firework_rocket ~ ~ ~ {Life:99,LifeTime:-1,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",colors:[I;16751882,16751170]},{shape:"burst",colors:[I;16751882,16751170]}]}}},Tags:["in.inferno_firework"]}


playsound entity.generic.burn hostile @a[distance=..32] ~ ~ ~ 2 1.8

playsound entity.blaze.hurt hostile @a[distance=..32] ~ ~ ~ 2 1.8


particle trial_spawner_detection ~ ~ ~ 0 0 0 .05 20 normal

execute positioned ~ ~ ~ run summon falling_block ~ ~0.5 ~ {BlockState:{id:fire}}

execute positioned ~ ~ ~1 run summon falling_block ~ ~0.5 ~ {BlockState:{id:fire}}
execute positioned ~ ~ ~-1 run summon falling_block ~ ~0.5 ~ {BlockState:{id:fire}}
execute positioned ~1 ~ ~ run summon falling_block ~ ~0.5 ~ {BlockState:{id:fire}}
execute positioned ~-1 ~ ~ run summon falling_block ~ ~0.5 ~ {BlockState:{id:fire}}



kill @s