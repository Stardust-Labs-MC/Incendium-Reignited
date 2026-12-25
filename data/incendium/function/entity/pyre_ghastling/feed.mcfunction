# feed the creature


execute positioned ^ ^ ^2 as @n[distance=..10,tag=in.pyre_ghastling,tag=in.baby,type=minecraft:happy_ghast] run data modify entity @s data.owner set from entity @p[advancements={incendium:technical/ghastling/pyre_feed_snow=true},distance=..10] UUID



execute positioned ^ ^ ^2 as @n[distance=..10,tag=in.pyre_ghastling,tag=in.baby,type=minecraft:happy_ghast] at @s run function incendium:entity/pyre_ghastling/eat

advancement revoke @s only incendium:technical/ghastling/pyre_feed_snow
