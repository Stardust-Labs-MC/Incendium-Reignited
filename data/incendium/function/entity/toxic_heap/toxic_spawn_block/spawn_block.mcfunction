
execute unless block ~ ~ ~ potent_sulfur run return run function incendium:entity/toxic_heap/toxic_spawn_block/broken
execute unless entity @p[distance=..25] run return fail


scoreboard players set #count in.dummy 0
execute as @e[tag=in.toxic_slime,distance=70,type=slime] run scoreboard players add #count in.dummy 1


particle copper_fire_flame ~ ~ ~ 0.66 0.66 0.66 0 5 normal @a[distance=..128]
particle item{item:slime_ball} ~ ~ ~ 0.65 0.65 0.65 0 5 normal @a[distance=..128]
execute if predicate incendium:chance/25_percent positioned ~ ~0.45 ~ run function incendium:entity/toxic_heap/toxic_spawn_block/effects
execute if predicate incendium:chance/10_percent run playsound entity.slime.squish block @a[distance=..12] ~ ~ ~ 1.3 0.5
execute if predicate incendium:chance/10_percent run playsound block.potent_sulfur.noxious_gas block @a[distance=..12] ~ ~ ~ 1.3 0.5


execute if score #count in.dummy matches ..9 if predicate incendium:chance/25_percent positioned ~ ~ ~ run function incendium:entity/toxic_heap/toxic_spawn_block/spawn_mob
execute if score #count in.dummy matches ..14 if predicate incendium:chance/8_percent positioned ~ ~ ~ run function incendium:entity/toxic_heap/toxic_spawn_block/spawn_mob
execute if score #count in.dummy matches ..14 if predicate incendium:chance/8_percent positioned ~ ~ ~ run function incendium:entity/toxic_heap/toxic_spawn_block/spawn_mob
execute if score #count in.dummy matches ..14 if predicate incendium:chance/8_percent positioned ~ ~ ~ run function incendium:entity/toxic_heap/toxic_spawn_block/spawn_mob
execute if score #count in.dummy matches ..14 if predicate incendium:chance/8_percent positioned ~ ~ ~ run function incendium:entity/toxic_heap/toxic_spawn_block/spawn_mob




