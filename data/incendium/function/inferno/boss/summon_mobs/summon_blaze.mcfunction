

#> from: incendium:inferno/boss/summon_mobs/events

#summon blazes


$summon blaze ~ ~ ~ {Tags:["in.inferno_entity","in.inferno_blaze","in.checked","in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)"],Health:20f}

#execute as @n[type=vex,tag=in.inferno_entity,tag=!in.checked,distance=..1] at @s run function incendium:inferno/boss/inferno_entity_init

playsound minecraft:entity.evoker.prepare_attack hostile @a[distance=..32] ~ ~ ~ 2 .95

particle trial_spawner_detection_ominous ~ ~ ~ 0 0 0 .05 20 force @a[distance=..64]
particle soul ~ ~ ~ 0 0 0 .1 15 force @a[distance=..64]
particle soul_fire_flame ~ ~ ~ 0 0 0 .1 15 force @a[distance=..64]
particle soul_fire_flame ~ ~ ~ 0 0 0 .2 15 force @a[distance=..64]


function incendium:inferno/boss/dash/begin_dash_random with entity @s data


data modify entity @s Motion[1] set value 0.6