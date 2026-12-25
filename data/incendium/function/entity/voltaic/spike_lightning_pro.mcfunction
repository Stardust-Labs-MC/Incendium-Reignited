

summon lightning_bolt ~ ~ ~ {Silent:true}
execute as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,distance=..5] run damage @s 10 lightning_bolt by @n[type=lightning_bolt,distance=..12]
particle minecraft:end_rod ~ ~ ~ 0 0 0 0.3 60
particle minecraft:wax_off ~ ~ ~ 0 0 0 35 60
playsound minecraft:entity.lightning_bolt.thunder weather @a[distance=..256] ^ ^ ^ 2 1 0.75
playsound minecraft:entity.lightning_bolt.impact weather @a[distance=..86] ^ ^ ^ 2 1 0.75