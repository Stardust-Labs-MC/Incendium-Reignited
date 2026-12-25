# from: player/on_block
# @s: player being hit

# gives poison to nearby entities
execute as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,distance=0.001..4.5] at @s run function incendium:item/radiation_shield/block_effects

# shield cooldown
scoreboard players set @s in.shield_cd 120

# audiovisuals
playsound minecraft:entity.evoker.cast_spell player @a[distance=..16] ~ ~ ~ 1 0.75 0.5
summon area_effect_cloud ~ ~0.5 ~ {custom_particle:{type:dust, color:[0,1,0],scale:2},Radius:0.5f,RadiusPerTick:0.8f,Duration:8,WaitTime:0}
summon area_effect_cloud ~ ~0.8 ~ {custom_particle:{type:totem_of_undying},Radius:0.5f,RadiusPerTick:0.8f,Duration:8,WaitTime:0}
particle dust{color:[0,1,0],scale:2} ~ ~ ~ 4.5 4.5 4.5 1 10
