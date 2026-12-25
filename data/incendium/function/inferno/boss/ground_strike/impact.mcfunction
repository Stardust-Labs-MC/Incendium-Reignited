#> from: incendium:inferno/boss/ground_strike/events


tag @s remove in.hovering_inferno_in_attack
tag @s remove in.hovering_inferno_disables_dash


summon breeze_wind_charge ~ ~ ~ {Motion:[0,-1,0]}

function incendium:inferno/boss/damage_math {current_attack_damage:20}
execute as @e[distance=0.001..4,type=!#incendium:other,predicate=!incendium:player/creative_spectator,tag=!in.hovering_inferno] run function incendium:inferno/boss/damage with storage incendium:temp temp

#sounds
playsound entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 3 .9

playsound entity.warden.sonic_boom hostile @a[distance=..64] ~ ~ ~ 3 1.5

playsound entity.blaze.hurt hostile @a[distance=..64] ~ ~ ~ 3 .5


#particles

particle minecraft:dust_pillar{block_state:"lava"} ~ ~ ~ 1 .5 1 3 20 force @a[distance=..32]
    particle minecraft:dust_pillar{block_state:"minecraft:red_sand"} ~ ~.5 ~ 1 .4 1 0.2 10 normal
particle minecraft:dust_pillar{block_state:"lava"} ~ ~ ~ 1 .5 1 3 150 normal @a[distance=..32]

particle trial_spawner_detection ~ ~ ~ 0 0 0 .2 40 normal @a[distance=..32]

particle large_smoke ~ ~ ~ 0 0 0 .2 10 normal @a[distance=..32]

particle flame ~ ~ ~ 0 0 0 .1 15 force @a[distance=..64]
particle flame ~ ~ ~ 0 0 0 .2 5 force @a[distance=..64]

particle explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]



scoreboard players set $raycast_run in.storage 0
execute align y positioned ~ ~.2 ~ rotated ~ 0 run function incendium:inferno/boss/ground_strike/wave_create with entity @s data


# SET FIRES

execute positioned ~ ~ ~ run fill ~ ~ ~ ~ ~ ~ fire replace #incendium:permeable

execute positioned ~ ~ ~1 run fill ~ ~ ~ ~ ~ ~ fire replace #incendium:permeable
execute positioned ~ ~ ~-1 run fill ~ ~ ~ ~ ~ ~ fire replace #incendium:permeable
execute positioned ~1 ~ ~ run fill ~ ~ ~ ~ ~ ~ fire replace #incendium:permeable
execute positioned ~-1 ~ ~ run fill ~ ~ ~ ~ ~ ~ fire replace #incendium:permeable

execute positioned ~1 ~ ~1 run fill ~ ~ ~ ~ ~ ~ fire replace #incendium:permeable
execute positioned ~1 ~ ~-1 run fill ~ ~ ~ ~ ~ ~ fire replace #incendium:permeable
execute positioned ~-1 ~ ~-1 run fill ~ ~ ~ ~ ~ ~ fire replace #incendium:permeable
execute positioned ~-1 ~ ~1 run fill ~ ~ ~ ~ ~ ~ fire replace #incendium:permeable

data modify entity @s Motion[1] set value -2
