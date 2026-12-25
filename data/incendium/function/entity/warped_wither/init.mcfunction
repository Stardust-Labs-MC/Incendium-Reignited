

tag @s add in.checked
tag @s add in.warped_wither

particle large_smoke ~ ~ ~ 0.0 0.0 0.0 0.4 150 force
particle reverse_portal ~ ~ ~ 0.0 0.0 0.0 2 150 force
stopsound @a hostile entity.wither.spawn
playsound entity.wither.spawn hostile @a ~ ~ ~ 1 0.5
attribute @s minecraft:scale base set 1.5
attribute @s minecraft:max_health base set 800
data modify entity @s Health set value 800
effect give @s minecraft:trial_omen infinite 0
data modify entity @s DeathLootTable set value "incendium:entity/warped_wither"


execute as @a[distance=..24,predicate=!incendium:player/creative_spectator] at @s run function incendium:entity/warped_wither/player