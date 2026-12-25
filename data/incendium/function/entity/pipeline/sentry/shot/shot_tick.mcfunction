

# not yet reached target, decrease score
scoreboard players remove @s[scores={in.spell=1..}] in.spell 1


# loop until the attack reaches target
execute if score @s in.spell matches 1.. run return run schedule function incendium:entity/pipeline/sentry/shot/loop 2t replace


execute if score @s in.spell matches 0 run tag @s remove in.sentry_attack
execute if score @s in.spell matches 0 run data modify entity @s NoAI set value false
execute if score @s in.spell matches 0 anchored eyes run function incendium:entity/pipeline/sentry/lightning/start_ray
