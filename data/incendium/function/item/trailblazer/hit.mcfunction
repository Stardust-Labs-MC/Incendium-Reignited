
# Sounds and visuals
particle minecraft:flame ~ ~0.2 ~ 0 0 0 0.5 180 force @a[distance=..256]
particle minecraft:flame ~ ~0.2 ~ 0 0 0 0.35 130 force @a[distance=..256]
particle minecraft:flame ~ ~0.2 ~ 2 2 2 0.05 70 force @a[distance=..256]
particle minecraft:trial_spawner_detection ~ ~0.2 ~ 2 2 2 0 20 force @a[distance=..256]
particle minecraft:wax_on ~ ~0.2 ~ 2 2 2 0 30 force @a[distance=..256]
particle minecraft:wax_on ~ ~0.2 ~ 0.2 0.2 0.2 100 60 force @a[distance=..256]
particle minecraft:small_flame ~ ~0.2 ~ 0 0 0 0.5 210 force @a[distance=..256]
playsound entity.dragon_fireball.explode player @a[distance=..32] ~ ~ ~ 2 1


data modify storage incendium:temp temp.start_pos_x set from entity @s data.start_pos_x
data modify storage incendium:temp temp.start_pos_y set from entity @s data.start_pos_y
data modify storage incendium:temp temp.start_pos_z set from entity @s data.start_pos_z
data modify storage incendium:temp temp.end_pos_x set from entity @s Pos[0]
data modify storage incendium:temp temp.end_pos_y set from entity @s Pos[1]
data modify storage incendium:temp temp.end_pos_z set from entity @s Pos[2]
data modify storage incendium:temp temp.pow set value 0
data modify storage incendium:temp temp.pow set from entity @s weapon.components."minecraft:enchantments"."minecraft:power"

execute store result storage incendium:temp temp.damage float 0.1 run compute default float incendium:trailblazer_damage

data modify storage incendium:temp temp.owner_seg1 set from entity @s Owner[0]
data modify storage incendium:temp temp.owner_seg2 set from entity @s Owner[1]
data modify storage incendium:temp temp.owner_seg3 set from entity @s Owner[2]
data modify storage incendium:temp temp.owner_seg4 set from entity @s Owner[3]

execute at @n[tag=in.trailblazer_target] as @e[tag=!in.trailblazer_target,type=!#incendium:other,predicate=!incendium:player/creative_spectator,distance=..2.25] run tag @s add in.trailblazer_target
execute at @s as @e[tag=!in.trailblazer_target,type=!#incendium:other,predicate=!incendium:player/creative_spectator,distance=..2.25] run tag @s add in.trailblazer_target
execute as @e[tag=in.trailblazer_target] run function incendium:item/trailblazer/damage with storage incendium:temp temp


kill @s[type=#arrows]

