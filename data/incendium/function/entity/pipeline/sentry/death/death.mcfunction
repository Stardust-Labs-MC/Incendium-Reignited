particle end_rod ~ ~1.5 ~ 0 0 0 .2 40 normal @a[distance=..128]
kill @s
playsound minecraft:entity.blaze.death hostile @a[distance=..32] ~ ~ ~ 1 1
playsound minecraft:entity.iron_golem.hurt hostile @a[distance=..32] ~ ~ ~ 1 .6

tag @s add in.entity_dead