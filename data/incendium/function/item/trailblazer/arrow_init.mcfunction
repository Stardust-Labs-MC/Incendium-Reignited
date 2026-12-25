# @s: arrow

data modify entity @s damage set value 0
data modify entity @s crit set value false

execute on origin run execute as @s[tag=!in.UUID_checked] run function incendium:entity/uuid_tag/start

execute if entity @s[type=!spectral_arrow] on origin at @s as @e[type=!#incendium:other,distance=..1.5] run function incendium:item/trailblazer/arrow_fail

execute at @s on origin if entity @s[scores={in.trailblazer=19..}] as @n[type=spectral_arrow,tag=!in.trailblazer_arrow,distance=..2] run tag @s add in.trailblazer_arrow
execute at @s on origin unless entity @s[scores={in.trailblazer=19..}] as @n[type=spectral_arrow,tag=!in.trailblazer_arrow,distance=..2] run tag @s add in.trailblazer_weak_arrow
execute on origin run scoreboard players reset @s in.trailblazer

# Spectral arrow particles/effect
execute if entity @s[type=spectral_arrow,tag=in.trailblazer_arrow] run function incendium:item/trailblazer/trailblazer_arrow_init

# Sounds and visuals
execute at @s as @s[type=spectral_arrow] run particle minecraft:small_flame ^ ^ ^ 0 0 0 0.3 50 normal @a[distance=..128]


execute if entity @s[type=spectral_arrow,tag=in.trailblazer_arrow] run schedule function incendium:item/trailblazer/arrow_loop 1t replace


kill @s[type=!spectral_arrow]
