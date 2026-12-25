# @s: toxic slime

execute on target if entity @s[type=!#incendium:other,tag=!in.toxic_slime,distance=..2.5,predicate=!incendium:player/creative_spectator,predicate=!incendium:effect/poison] run effect give @s minecraft:poison 5 2

execute on target if entity @s[type=!#incendium:other,tag=!in.toxic_slime,distance=..2.5,predicate=!incendium:player/creative_spectator] run damage @s 3 mob_attack by @n[tag=in.toxic_slime,distance=..4]

execute if predicate incendium:tick/40 run particle copper_fire_flame ~ ~ ~ 2 2 2 0.03 6 normal @a[distance=..128]


execute if predicate incendium:chance/15_percent run function incendium:entity/toxic_heap/toxic_slime/sounds

function incendium:entity/toxic_heap/toxic_slime/despawn_check
