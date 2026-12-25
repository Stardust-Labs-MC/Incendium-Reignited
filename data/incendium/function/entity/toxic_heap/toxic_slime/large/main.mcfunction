# @s: toxic slime

execute if predicate incendium:chance/60_percent if predicate incendium:tick/60 on target if entity @s[type=!#incendium:other,tag=!in.toxic_slime,distance=..7,predicate=!incendium:player/creative_spectator] as @n[tag=in.toxic_slime_large,distance=..4] positioned ~ ~1 ~ run function incendium:entity/toxic_heap/toxic_slime/large/attack

execute on target if entity @s[type=!#incendium:other,tag=!in.toxic_slime,distance=..2.75,predicate=!incendium:player/creative_spectator] run damage @s 5 mob_attack by @n[tag=in.toxic_slime,distance=..4]

execute if predicate incendium:tick/40 run particle copper_fire_flame ~ ~ ~ 2 2 2 0.03 6 normal @a[distance=..128]


execute if predicate incendium:chance/15_percent run function incendium:entity/toxic_heap/toxic_slime/sounds


function incendium:entity/toxic_heap/toxic_slime/despawn_check
