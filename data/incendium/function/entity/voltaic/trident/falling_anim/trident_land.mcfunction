

playsound item.trident.thunder block @a[distance=..64] ~ ~ ~ 5 .8

playsound minecraft:block.chain.break block @a[distance=..32] ~ ~ ~ 3 .5
playsound minecraft:block.chain.place block @a[distance=..32] ~ ~ ~ 2 1.5
playsound minecraft:block.copper_bulb.break block @a[distance=..32] ~ ~ ~ 3 1.5
playsound minecraft:block.stone_button.click_off block @a[distance=..64] ~ ~ ~ 3 .5

particle flash{color:[1,1,1,0]} ~ ~ ~ 0 0 0 0 5 normal @a[distance=..128]

execute at @s as @e[type=!#incendium:other,distance=..3,predicate=!incendium:player/creative_spectator] run damage @s 8 incendium:thunder at ~ ~ ~ 

execute positioned ~ ~-1 ~ run function incendium:entity/voltaic/spike_lightning
particle minecraft:gust_emitter_small ~ ~0.3 ~ 0 0 0 1 1 normal @a[distance=..128]
particle minecraft:explosion_emitter ~ ~0.3 ~ 0 0 0 1 1 normal @a[distance=..128]
particle wax_off ~ ~1.5 ~ 0 0 0 30 40 normal @a[distance=..128]
particle end_rod ~ ~1.5 ~ 0 0 0 .3 60 normal @a[distance=..128]
particle end_rod ~ ~1.5 ~ 0 0 0 .8 60 normal @a[distance=..128]
particle soul_fire_flame ~ ~1.5 ~ 0 0 0 2 60 normal @a[distance=..128]


scoreboard players reset @s in.idle
tag @s add in.pylon_trident_interaction_on

