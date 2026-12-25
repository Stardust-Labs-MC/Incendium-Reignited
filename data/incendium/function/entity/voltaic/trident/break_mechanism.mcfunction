
playsound minecraft:block.chain.break block @a[distance=..32] ~ ~ ~ 3 .5
playsound minecraft:block.chain.place block @a[distance=..32] ~ ~ ~ 2 1.5
playsound minecraft:block.copper_bulb.break block @a[distance=..32] ~ ~ ~ 3 1.5
playsound minecraft:item.trident.thunder block @a[distance=..64] ~ ~ ~ 3 .5


execute at @s as @e[type=!#incendium:other,distance=..3,predicate=!incendium:player/creative_spectator] run damage @s 8 incendium:thunder at ~ ~ ~ 
execute at @s as @a[distance=..20] run effect give @s darkness 7 0 true


function incendium:entity/voltaic/spike_lightning

particle wax_off ~ ~ ~ 0 0 0 22 50 normal @a[distance=..128]
particle end_rod ~ ~ ~ 0 0 0 1 30 normal @a[distance=..128]


scoreboard players set @s in.idle 400 