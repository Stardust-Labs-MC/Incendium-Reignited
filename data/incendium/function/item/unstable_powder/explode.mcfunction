kill @s[type=area_effect_cloud,predicate=incendium:is/unstable_powder]

# audiovisuals
playsound minecraft:item.trident.thunder player @a[distance=..60] ~ ~ ~ 0.4 1.6 0
playsound minecraft:block.bell.use player @a[distance=..60] ~ ~ ~ 2 1.5
playsound minecraft:block.bell.resonate player @a[distance=..60] ~ ~ ~ 2 1.25
particle minecraft:wax_on ~ ~ ~ 35 35 35 0.3 450 normal @a[distance=..128]
particle minecraft:flash{color:[1,1,1,0]} ~ ~ ~ 0 0 0 10 40 normal @a[distance=..128]
particle minecraft:end_rod ~ ~ ~ 0 0 0 0.4 250

effect give @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,distance=..35] glowing 60 0 true