# throw the loot at the nearest living player

rotate @s facing entity @p[gamemode=!spectator,distance=..10]

execute facing entity @p[gamemode=!spectator,distance=..10] eyes positioned 0.0 0.0 0.0 run tp @s ^ ^ ^0.4
data modify storage incendium:temp temp.Motion set from entity @s Pos
tp ~ ~ ~

data modify entity @s Motion set from storage incendium:temp temp.Motion