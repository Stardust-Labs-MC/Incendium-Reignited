
playsound item.mace.smash_ground_heavy neutral @a[distance=..25] ~ ~ ~ 1 1
particle item{item:heavy_core} ~ ~ ~ 4.5 0 4.5 0.1 130 normal @a[distance=..128]
execute as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,tag=!in.castle,distance=..4.5] run damage @s 16 mace_smash by @n[tag=in.blacksmith,distance=..2,type=minecraft:piglin_brute]
execute unless entity @s[predicate=incendium:effect/weakness] as @e[type=!#incendium:other,tag=!in.castle,distance=..4.5,predicate=!incendium:player/creative_spectator] run function incendium:entity/castle/blacksmith/armor_dent
tag @s remove in.hammer_time
scoreboard players reset @s in.idle