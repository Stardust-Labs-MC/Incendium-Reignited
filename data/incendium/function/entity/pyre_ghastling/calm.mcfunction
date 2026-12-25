#calm down

tag @s remove in.burning
data modify entity @s Silent set value false
data remove entity @s DeathLootTable
scoreboard players set @s in.spell 400
attribute @s minecraft:flying_speed base reset
particle minecraft:happy_villager ~ ~0.75 ~ 0.55 0.75 0.55 1 8 normal @a[distance=..128]
playsound minecraft:block.candle.extinguish neutral @a[distance=..20] ~ ~ ~ 1 0.5
playsound minecraft:entity.ghastling.ambient neutral @a[distance=..20] ~ ~ ~ 1 0.75


advancement grant @p[distance=..10,advancements={incendium:technical/ghastling/pyre_feed_snow=true}] only incendium:quartz_flats/pyre_ghastling/root