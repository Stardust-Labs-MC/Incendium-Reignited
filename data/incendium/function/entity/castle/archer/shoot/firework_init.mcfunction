# > @s: firework
rotate @s facing entity @n[type=!#incendium:other,tag=in.valid_player,distance=..100] eyes


execute positioned 0.0 0.0 0.0 run tp ^ ^ ^1.75
data modify storage incendium:temp temp.Motion set from entity @s Pos
tp ~ ~ ~

data modify entity @s Motion set from storage incendium:temp temp.Motion

# tags
tag @s add in.checked
tag @s add in.air_toggle
tag @s add in.temp_arrow
tag @s add in.timed_death
