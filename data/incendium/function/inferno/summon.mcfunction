
#sfx

playsound minecraft:block.trial_spawner.spawn_item_begin block @a[distance=..32] ~ ~ ~ 2 .5 1

playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 3 1 0

playsound minecraft:block.glass.break hostile @a[distance=..64] ~ ~ ~ 3 .5 0
playsound item.ominous_bottle.dispose hostile @a[distance=..64] ~ ~ ~ 3 .5 0


playsound minecraft:block.amethyst_cluster.break hostile @a[distance=..64] ~ ~ ~ 3 1.5 0
playsound minecraft:block.amethyst_cluster.break hostile @a[distance=..64] ~ ~ ~ 3 1.5 0
playsound minecraft:block.amethyst_cluster.break hostile @a[distance=..64] ~ ~ ~ 3 .5 0
playsound minecraft:block.amethyst_cluster.break hostile @a[distance=..64] ~ ~ ~ 3 .7 0
playsound minecraft:block.amethyst_cluster.break hostile @a[distance=..64] ~ ~ ~ 3 .7 0
playsound minecraft:block.amethyst_cluster.break hostile @a[distance=..64] ~ ~ ~ 3 .7 0

playsound block.respawn_anchor.set_spawn hostile @a[distance=..64] ~ ~ ~ 3 .7 0.1


playsound minecraft:entity.blaze.hurt hostile @a[distance=..64] ~ ~ ~ 3 .7 0
playsound minecraft:entity.blaze.ambient hostile @a[distance=..64] ~ ~ ~ 3 2 0
playsound minecraft:entity.blaze.ambient hostile @a[distance=..64] ~ ~ ~ 3 1 0
playsound minecraft:entity.blaze.ambient hostile @a[distance=..64] ~ ~ ~ 3 .7 0


#particles


particle minecraft:end_rod ~ ~3 ~ 0 6 0 0.5 70 normal

particle minecraft:explosion_emitter
particle minecraft:end_rod ~ ~ ~ 0 0 0 0.5 50 force @a[distance=..64]

#

particle soul ~ ~1 ~ 5 3 5 .1 40 normal @a[distance=..64]
particle soul_fire_flame ~ ~1 ~ 0 .6 0 .15 10 force @a[distance=..64]
particle soul ~ ~1 ~ 0 .6 0 .1 20 force @a[distance=..64]
particle soul ~ ~1 ~ 0 .6 0 .2 40 force @a[distance=..64]
particle soul ~ ~1 ~ 0 .6 0 .3 30 force @a[distance=..64]


####



# summon the damn thing
function incendium:admin/summon/hovering_inferno


# player
advancement grant @a[distance=..32,gamemode=!spectator] only incendium:infernal_dunes/inferno/summon



#####################

function incendium:inferno/spawning/lightning/star_shape
