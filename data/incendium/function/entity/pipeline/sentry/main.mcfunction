# main


execute store result score @s in.random run random value 1..500

# Pretty particle and sounds
execute if score @s in.random matches 1..3 run playsound block.vault.activate player @a[distance=..24] ~ ~ ~ 1.4 0.5
execute if score @s in.random matches 5..7 run playsound block.vault.insert_item player @a[distance=..24] ~ ~ ~ 1.4 0.5
execute if score @s in.random matches 9..11 run playsound block.trial_spawner.detect_player player @a[distance=..24] ~ ~ ~ 1.4 0.5
execute if score @s in.random matches 13..15 run playsound entity.copper_golem.item_drop player @a[distance=..24] ~ ~ ~ 1.4 0.65

scoreboard players remove @s[scores={in.spell_cd=1..}] in.spell_cd 1

execute unless score @s in.spell_cd matches 1.. on target unless predicate incendium:wearing/copper_check run tag @s add in.sentry_target

scoreboard players reset @s in.random
execute unless score @s in.spell_cd matches 1.. if entity @n[type=!#incendium:other,tag=in.sentry_target,distance=..30] run return run function incendium:entity/pipeline/sentry/shot/shot_init
execute unless score @s in.spell_cd matches 1.. unless entity @n[type=!#incendium:other,tag=in.sentry_target,distance=..30] if predicate incendium:chance/5_percent run return run playsound entity.copper_golem_oxidized.spin player @a[distance=..24] ~ ~ ~ 2 0.9
