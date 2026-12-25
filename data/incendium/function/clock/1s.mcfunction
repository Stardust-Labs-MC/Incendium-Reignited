
#spawn those castle guys
execute as @e[tag=in.spawn,tag=!in.checked,type=marker] at @s if entity @p[distance=..64] positioned ~ ~-1 ~ run function incendium:entity/structure_spawn/castle/range


# mojang plz give us better mob spawning
execute as @e[tag=!in.sentry,tag=!in.dune_blaze,tag=!in.checked,type=blaze] run function incendium:entity/dune_blaze/check

execute as @e[tag=!in.warrior,tag=!in.ruined_lab,tag=!in.director,tag=!in.checked,type=wither_skeleton] run function incendium:entity/withered/check

execute in minecraft:the_nether if score %warped_wither_spawn in.config matches 1 as @e[tag=!in.warped_wither,tag=!in.checked,type=wither] at @s if entity @p[predicate=!incendium:player/creative_spectator,distance=..24,predicate=incendium:effect/ominous] run function incendium:entity/warped_wither/init

## vault checker

execute as @e[tag=in.vault_checker,type=marker] at @s run function incendium:entity/vault_checker/main


# randomly strike lightning at crystal spikes in voltaic heaps
execute as @e[tag=in.voltaic_lightning_marker,predicate=incendium:location/nether,type=marker] at @s run function incendium:entity/voltaic/spike_main


## Toxic Heap
# randomly summon toxic slime around toxic slime markers in toxic heaps
execute if score %toxic_slime_spawn in.config matches 1 as @e[tag=in.toxic_slime_marker,predicate=incendium:location/nether,type=marker] at @s run function incendium:entity/toxic_heap/toxic_spawn_block/spawn_block
# sick piglins
effect give @e[type=#incendium:piglins,tag=!in.castle,predicate=incendium:biome/toxic_heap] poison 10 1


execute as @a[tag=!in.UUID_checked] run function incendium:entity/uuid_tag/start




schedule function incendium:clock/1s 1s