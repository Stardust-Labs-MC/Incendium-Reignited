# Sounds and visuals
particle minecraft:flame ~ ~0.2 ~ 0 0 0 0.4 110 force @a[distance=..256]
particle minecraft:small_flame ~ ~0.2 ~ 0 0 0 0.4 110 force @a[distance=..256]
particle minecraft:flame ~ ~0.2 ~ 0.2 0.2 0.2 2 60 force @a[distance=..256]
particle minecraft:small_flame ~ ~0.2 ~ 0 0 0 0.5 200 force @a[distance=..256]
playsound entity.dragon_fireball.explode player @a[distance=..32] ~ ~ ~ 2 1

data modify storage incendium:temp temp.damage set value 6

data modify storage incendium:temp temp.owner_seg1 set from entity @s Owner[0]
data modify storage incendium:temp temp.owner_seg2 set from entity @s Owner[1]
data modify storage incendium:temp temp.owner_seg3 set from entity @s Owner[2]
data modify storage incendium:temp temp.owner_seg4 set from entity @s Owner[3]

execute at @n[tag=in.trailblazer_target] as @e[tag=!in.trailblazer_target,type=!#incendium:other,predicate=!incendium:player/creative_spectator,distance=..2.25] run tag @s add in.trailblazer_target
execute at @s as @e[tag=!in.trailblazer_target,type=!#incendium:other,predicate=!incendium:player/creative_spectator,distance=..2.25] run tag @s add in.trailblazer_target
execute as @e[tag=in.trailblazer_target] run function incendium:item/trailblazer/damage with storage incendium:temp temp

kill @s[type=#arrows]

