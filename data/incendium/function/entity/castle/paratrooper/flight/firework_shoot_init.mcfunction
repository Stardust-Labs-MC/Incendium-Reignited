

# > @s: firework
rotate @s facing entity @n[type=!#incendium:other,tag=in.temp_target,distance=..60] eyes
data modify entity @s Owner set from storage incendium:temp temp.owner
data modify entity @s Rotation set from storage incendium:temp temp.rotate


execute positioned 0.0 0.0 0.0 run tp ^ ^ ^1.75
data modify storage incendium:temp temp.Motion set from entity @s Pos
tp ~ ~ ~

data modify entity @s Motion set from storage incendium:temp temp.Motion

# tags
tag @s add in.checked