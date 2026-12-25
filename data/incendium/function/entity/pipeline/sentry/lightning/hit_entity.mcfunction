# damages in a 0.5 block range
execute as @e[type=!#incendium:other,type=!minecraft:copper_golem,predicate=!incendium:player/creative_spectator,distance=..0.75,tag=!in.pipeline] run damage @s 8 incendium:thunder by @n[distance=..30,type=blaze,tag=in.sentry]

# sound and visuals
particle minecraft:wax_off ~ ~0.5 ~ 0 0 0 40 100 normal @a[distance=..128]
particle minecraft:end_rod ~ ~0.5 ~ 0 0 0 0.6 100 normal @a[distance=..128]
playsound item.trident.thunder player @a[distance=..30] ~ ~ ~ 2 2

tag @s remove in.hit_tag