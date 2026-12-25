


execute on origin at @s facing entity @e[tag=in.in_motion,limit=1,type=fireball] eyes positioned 0.0 0.0 0.0 positioned ^ ^ ^0.6 run tp @e[tag=in.in_motion,limit=1,type=fireball] ~ ~ ~
data modify storage incendium:temp temp.Motion set from entity @s Pos
tp ~ ~ ~
