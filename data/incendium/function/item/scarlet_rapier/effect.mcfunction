# effects on hit/kill

particle minecraft:item{item:redstone} ~ ~1 ~ 0 0 0 0.1 150 normal @a[distance=..128]


playsound minecraft:entity.evoker.cast_spell player @a[distance=..16] ~ ~ ~ 2 1
playsound minecraft:entity.zombie.converted_to_drowned player @a[distance=..16] ~ ~ ~ 0.75 1.25

effect give @s regeneration 4 1

effect give @s[predicate=incendium:chance/25_percent] instant_health

advancement revoke @s[advancements={incendium:technical/kill_scarlet_rapier=true}] only incendium:technical/kill_scarlet_rapier
