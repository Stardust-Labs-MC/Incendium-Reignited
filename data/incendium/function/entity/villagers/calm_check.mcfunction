
# chance to lower the timer on their anger
execute if entity @s[tag=in.angry] unless entity @n[type=!#incendium:other,tag=!in.village_piglin,distance=..5,predicate=!incendium:player/creative_spectator] if predicate incendium:chance/95_percent run scoreboard players remove @s[scores={in.timer=1..}] in.timer 1

# we no longer angy, celebrate and fix stats
execute if entity @s[tag=in.angry] unless score @s in.timer matches 1.. run function incendium:entity/villagers/calm_villager

execute if data entity @s Brain.memories."minecraft:angry_at" as @s[tag=!in.angry] unless predicate incendium:holding/gold_ingot run data remove entity @s Brain.memories."minecraft:angry_at"

