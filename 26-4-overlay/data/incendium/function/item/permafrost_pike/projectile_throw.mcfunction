# from: function/item/permafrost_pike/summon_projectile
# @s: ice_ball entity

tag @s add in.in_motion
execute on origin at @s positioned 0.0 0.0 0.0 positioned ^ ^ ^1.6 run tp @e[tag=in.chilling_ice_ball,tag=in.in_motion,limit=1,type=snowball] ~ ~ ~
data modify storage incendium:temp temp.Motion set from entity @s Pos
tp ~ ~ ~
tag @s remove in.in_motion
data modify entity @s Motion set from storage incendium:temp temp.Motion

