# the creature is feed


stopsound @s neutral minecraft:entity.armadillo.eat

particle minecraft:heart ~ ~0.5 ~ 0.4 0.4 0.4 1 3 normal @a[distance=..128]

scoreboard players remove @s[scores={in.spell=1..},tag=in.burning] in.spell 1
scoreboard players remove @s[scores={in.spell=1..},tag=!in.burning,predicate=!incendium:is/age_locked] in.spell 40


execute if score @s in.spell matches 400 run function incendium:entity/pyre_ghastling/calm

execute if score @s in.spell matches ..0 unless predicate incendium:is/age_locked run function incendium:entity/pyre_ghastling/grow



playsound minecraft:entity.armadillo.eat neutral @a[distance=..20] ~ ~ ~ 1 0.75
