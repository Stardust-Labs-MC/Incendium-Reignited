

execute as @e[type=!#incendium:other,tag=!in.toxic_slime,distance=..5,predicate=!incendium:player/creative_spectator,predicate=!incendium:effect/poison] run effect give @s minecraft:poison 6 3


particle copper_fire_flame ~ ~ ~ 0.0 0.0 0.0 0.2 45 normal @a[distance=..128]
playsound entity.slime.attack hostile @a[distance=..12] ~ ~ ~ 1.3 0.5 0.3