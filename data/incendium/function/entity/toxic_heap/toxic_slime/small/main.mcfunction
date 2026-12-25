# @s: toxic slime

execute if predicate incendium:chance/85_percent on target if entity @s[tag=!in.toxic_slime,distance=..2,predicate=!incendium:player/creative_spectator,predicate=!incendium:effect/poison,type=!#incendium:other] run effect give @s minecraft:poison 5 1


execute if predicate incendium:tick/40 run particle copper_fire_flame ~ ~ ~ 2 2 2 0.03 4 normal @a[distance=..128]


execute if predicate incendium:chance/15_percent run function incendium:entity/toxic_heap/toxic_slime/sounds

function incendium:entity/toxic_heap/toxic_slime/despawn_check
