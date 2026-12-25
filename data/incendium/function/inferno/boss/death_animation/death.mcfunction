
scoreboard players set @s in.mob_tick 80200


particle end_rod ~ ~1 ~ 0 0 0 .3 10 force @a[distance=..64]
playsound entity.blaze.death hostile @a[distance=..32] ~ ~ ~ 2 .75
playsound entity.blaze.death hostile @a[distance=..32] ~ ~ ~ 2 .6



execute positioned ~ ~1 ~ if entity @s[tag=in.hovering_inferno] unless items entity @s weapon.* totem_of_undying run function incendium:inferno/defeat with entity @s data


particle minecraft:soul ~ ~1 ~ 0 0 0 .2 100 force @a[distance=..64]

particle minecraft:trial_spawner_detection_ominous ~ ~1 ~ 1 3 1 0 30 force @a[distance=..64]

execute positioned ~ ~1 ~ run tag @n[distance=..3,type=item] add in.hovering_inferno_key
execute positioned ~ ~1 ~ run data merge entity @n[distance=..3,type=item] {NoGravity:1b,Motion:[0,-0.12,0]}
execute positioned ~ ~1 ~ as @e[distance=..64,limit=1,type=item,tag=in.hovering_inferno_key] at @s run function incendium:inferno/boss/death_animation/key_particle