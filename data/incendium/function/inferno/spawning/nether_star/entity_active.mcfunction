scoreboard players add @s in.mob_tick 1

#interpolation

execute if score @s in.mob_tick matches 5 run data modify entity @s teleport_duration set value 3




execute rotated as @n[type=marker,tag=in.altar,distance=..24] run function incendium:inferno/spawning/nether_star/entity_active_tp_far
execute if score @s in.mob_tick matches ..409 at @s run rotate @s ~20 ~


#move toward altar center
execute at @s unless entity @n[type=marker,tag=in.altar,distance=..0.05] facing entity @n[type=marker,tag=in.altar,distance=..24] feet if score @s in.mob_tick matches 20.. run tp @s ^ ^ ^.05
execute at @s unless entity @n[type=marker,tag=in.altar,distance=..1] facing entity @n[type=marker,tag=in.altar,distance=..24] feet if score @s in.mob_tick matches 20.. run tp @s ^ ^ ^.1
execute at @s unless entity @n[type=marker,tag=in.altar,distance=..1] facing entity @n[type=marker,tag=in.altar,distance=..24] feet if score @s in.mob_tick matches 15..19 run tp @s ^ ^ ^.05




#once at center, prepare to spawn rising action
execute at @s if entity @n[type=marker,tag=in.altar,distance=..0.07] if score @s in.mob_tick matches 40..299 run scoreboard players set @s in.mob_tick 300

#### rising action!!
#ominous partles
execute if score @s in.mob_tick matches 340.. run particle minecraft:ominous_spawning ~ ~.2 ~ 0 0 0 5 1 normal @a[distance=..128]
execute if score @s in.mob_tick matches 300..430 run particle minecraft:ominous_spawning ~ ~.2 ~ 0 0 0 10 6 normal @a[distance=..128]
execute if score @s in.mob_tick matches 430 run particle minecraft:ominous_spawning ~ ~.2 ~ 0 0 0 12 200 normal @a[distance=..128]

##################
#sounds

execute if score @s in.mob_tick matches 300 run playsound block.trial_spawner.about_to_spawn_item block @a[distance=..32] ~ ~ ~ 2 .5 0.2
execute if score @s in.mob_tick matches 340 run playsound block.trial_spawner.about_to_spawn_item block @a[distance=..32] ~ ~ ~ 2 .5 0.2
execute if score @s in.mob_tick matches 380 run playsound block.trial_spawner.about_to_spawn_item block @a[distance=..32] ~ ~ ~ 2 .6 0.2

execute if score @s in.mob_tick matches 410 run playsound block.trial_spawner.about_to_spawn_item block @a[distance=..32] ~ ~ ~ 2 .8 0.2



execute if score @s in.mob_tick matches 390 run playsound minecraft:block.bell.resonate block @a[distance=..32] ~ ~ ~ 2 .7


execute if score @s in.mob_tick matches 410 run playsound block.trial_spawner.about_to_spawn_item block @a[distance=..32] ~ ~ ~ 2 1.1 0.2

execute if score @s in.mob_tick matches 420 run playsound block.trial_spawner.about_to_spawn_item block @a[distance=..32] ~ ~ ~ 2 2 0.2

################
execute if score @s in.mob_tick matches 436 positioned ~ ~12 ~ run function incendium:inferno/spawning/radial/init
execute if score @s in.mob_tick matches 439 positioned ~ ~10 ~ run function incendium:inferno/spawning/radial/init
execute if score @s in.mob_tick matches 442 positioned ~ ~8 ~ run function incendium:inferno/spawning/radial/init
execute if score @s in.mob_tick matches 445 positioned ~ ~6 ~ run function incendium:inferno/spawning/radial/init
execute if score @s in.mob_tick matches 448 positioned ~ ~4 ~ run function incendium:inferno/spawning/radial/init
execute if score @s in.mob_tick matches 451 positioned ~ ~2 ~ run function incendium:inferno/spawning/radial/init
execute if score @s in.mob_tick matches 454 positioned ~ ~ ~ run function incendium:inferno/spawning/radial/init
execute if score @s in.mob_tick matches 457 positioned ~ ~-2 ~ run function incendium:inferno/spawning/radial/init


#spins faster
execute if score @s in.mob_tick matches 410.. at @s run rotate @s ~35 ~

execute if score @s in.mob_tick matches 400.. run particle minecraft:wax_off ~ ~ ~ 0 0 0 20 3 normal @a[distance=..128]
execute if score @s in.mob_tick matches 400.. run particle minecraft:soul_fire_flame ~ ~ ~ 0 0 0 0.2 2 normal @a[distance=..128]

execute if score @s in.mob_tick matches 450.. run particle minecraft:end_rod ~ ~ ~ 0 0 0 0.5 5 normal @a[distance=..128]


execute if score @s in.mob_tick matches 450.. run particle minecraft:end_rod ~ ~3 ~ 0 5 0 0.0 10 normal @a[distance=..128]

execute if score @s in.mob_tick matches 457.. run particle minecraft:flash{color:16776958} ~ ~ ~ 0 0 0 0 7 normal @a[distance=..128]

#summon
execute if score @s in.mob_tick matches 460 run fill ~ ~5 ~ ~ ~-2 ~ minecraft:air destroy
execute if score @s in.mob_tick matches 462 if score %inferno_spawn in.config matches 1 run function incendium:inferno/summon
execute if score @s in.mob_tick matches 462 if score %inferno_spawn in.config matches 0 run function incendium:inferno/no_inferno_how_sad
execute if score @s in.mob_tick matches 462.. run kill @s
