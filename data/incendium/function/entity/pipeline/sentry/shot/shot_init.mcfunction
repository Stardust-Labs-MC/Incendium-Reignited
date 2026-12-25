# Start the process

# shot sound effect
playsound entity.wither.spawn player @a[distance=..20] ~ ~ ~ 1 2

# starts shot
scoreboard players set @s in.spell_cd 30
scoreboard players set @s in.spell 10
tag @s add in.sentry_attack
execute facing entity @n[type=!#incendium:other,tag=in.sentry_target] eyes run rotate @s ~ ~12
data modify entity @s NoAI set value true

execute as @n[type=!#incendium:other,tag=in.sentry_target] run tag @s remove in.sentry_target

function incendium:entity/pipeline/sentry/shot/ray_start_warning
function incendium:entity/pipeline/sentry/shot/shot_tick

