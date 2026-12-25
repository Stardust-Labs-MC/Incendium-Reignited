playsound block.respawn_anchor.deplete hostile @a[distance=..32] ~ ~ ~ 2 1.35 1
playsound minecraft:block.trial_spawner.spawn_mob hostile @a[distance=..32] ~ ~ ~ 2 1.1


particle trial_spawner_detection ~ ~1 ~ .3 .5 .3 .2 20 normal @a[distance=..32]
particle trial_spawner_detection ~ ~1 ~ .3 .5 .3 .05 50 normal @a[distance=..32]
particle poof ~ ~1 ~ .3 .5 .3 .05 10 force @a[distance=..64]

scoreboard players set $raycast_run_limit in.storage 999

rotate @s ~ ~

scoreboard players reset $raycast_run in.storage

$execute at @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] run summon marker ~ ~ ~ {Tags:["in.inferno_target_location","in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)"]}


$execute facing entity @n[type=marker,tag=in.inferno_target_location,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] feet run function incendium:inferno/boss/return_to_center/raycast with entity @s data

$kill @n[type=marker,tag=in.inferno_target_location,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=..128]

rotate @s ~ ~

##

execute at @s run particle trial_spawner_detection ~ ~1 ~ .3 .5 .3 .2 20 normal @a[distance=..32]
execute at @s run particle trial_spawner_detection ~ ~1 ~ .3 .5 .3 .05 50 normal @a[distance=..32]
execute at @s run particle poof ~ ~1 ~ .3 .5 .3 .05 10 force @a[distance=..64]
