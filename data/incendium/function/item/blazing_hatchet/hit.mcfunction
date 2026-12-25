# on hit

execute on attacker run tag @s[tag=!in.blazing] add in.blazing
execute at @s positioned ^ ^1.5 ^ as @e[type=!#incendium:other,distance=..3.5,tag=!in.blazing] run function incendium:item/blazing_hatchet/hit_effect

# visuals
playsound minecraft:entity.firework_rocket.blast player @a[distance=..16] ~ ~ ~ 2 0.6
playsound minecraft:entity.firework_rocket.large_blast player @a[distance=..16] ~ ~ ~ 2 1.125
particle minecraft:flame ~ ~1 ~ 0 0 0 0.2 100 normal @a[distance=..128]

execute on attacker run function incendium:item/blazing_hatchet/user_clear
