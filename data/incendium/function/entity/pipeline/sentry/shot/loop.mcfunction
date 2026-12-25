# loops the code at active targets
execute as @e[tag=in.sentry_attack,type=minecraft:blaze] run execute at @s run function incendium:entity/pipeline/sentry/shot/shot_tick


