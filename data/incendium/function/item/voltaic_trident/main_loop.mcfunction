
# increase lifetime score tracker
scoreboard players add @s in.lifetime 1


execute as @s[tag=in.crystal_hit_box] if data entity @s attack at @s run function incendium:item/voltaic_trident/break_check

# Pretty particle and sounds
execute as @s[type=block_display] if predicate incendium:chance/12_percent run particle minecraft:end_rod ~ ~0.85 ~ 4 4 4 0.02 6 normal @a[distance=..128]
execute as @s[type=block_display] if predicate incendium:chance/12_percent run particle minecraft:soul_fire_flame ~ ~0.85 ~ 4 4 4 0.15 4 normal @a[distance=..128]
execute as @s[type=block_display] if predicate incendium:chance/5_percent run playsound block.amethyst_block.chime player @a[distance=..24] ~ ~ ~ 2 0.5
execute as @s[type=block_display] if predicate incendium:chance/5_percent run playsound block.amethyst_block.resonate player @a[distance=..24] ~ ~ ~ 2 0.5

# Pretty particle and sounds but determined by its lifetime stage
execute if score @s[type=block_display] in.lifetime matches 6 run playsound entity.breeze.charge player @a[distance=..24] ~ ~2 ~ 2 0.5
execute if score @s[type=block_display] in.lifetime matches 6..20 positioned ~ ~2 ~ run function incendium:item/voltaic_trident/loop_visuals
execute if score @s[type=block_display] in.lifetime matches 6..20 positioned ~ ~2 ~ run function incendium:item/voltaic_trident/loop_visuals
execute if score @s[type=block_display] in.lifetime matches 6..9 if predicate incendium:chance/75_percent positioned ~ ~2 ~ run particle minecraft:electric_spark ~ ~0.85 ~ 5 5 5 1 6 normal @a[distance=..128]
execute if score @s[type=block_display] in.lifetime matches 10 run playsound entity.breeze.charge player @a[distance=..24] ~ ~2 ~ 2 0.6
execute if score @s[type=block_display] in.lifetime matches 10..20 positioned ~ ~2 ~ run function incendium:item/voltaic_trident/loop_visuals
execute if score @s[type=block_display] in.lifetime matches 10..20 positioned ~ ~2 ~ run function incendium:item/voltaic_trident/loop_visuals
execute if score @s[type=block_display] in.lifetime matches 10..13 if predicate incendium:chance/95_percent positioned ~ ~2 ~ run particle minecraft:electric_spark ~ ~0.85 ~ 5 5 5 1 8 normal @a[distance=..128]
execute if score @s[type=block_display] in.lifetime matches 14 run playsound entity.breeze.charge player @a[distance=..24] ~ ~2 ~ 2 0.75
execute if score @s[type=block_display] in.lifetime matches 14..20 positioned ~ ~2 ~ run function incendium:item/voltaic_trident/loop_visuals
execute if score @s[type=block_display] in.lifetime matches 14..20 positioned ~ ~2 ~ run function incendium:item/voltaic_trident/loop_visuals
execute if score @s[type=block_display] in.lifetime matches 14.. positioned ~ ~2 ~ run particle minecraft:electric_spark ~ ~0.85 ~ 5 5 5 1 12 normal @a[distance=..128]
execute if score @s[type=block_display] in.lifetime matches 17 run playsound entity.breeze.charge player @a[distance=..24] ~ ~2 ~ 2 0.85

# turn the small crystal big
execute if score @s[tag=!in.large] in.lifetime matches 4.. run function incendium:item/voltaic_trident/large_crystal

# time's up time to boom
execute if score @s[tag=in.crystal_top] in.lifetime matches 21.. run function incendium:item/voltaic_trident/explode
execute if score @s[tag=in.voltaic_crystal] in.lifetime matches 21.. run return run kill @s

# keep the loop non stop 
schedule function incendium:item/voltaic_trident/loop 3t replace
