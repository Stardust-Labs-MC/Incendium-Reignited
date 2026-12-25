# Make it shoot further
data modify storage incendium:temp temp.Motion set from entity @s Motion

execute store result storage incendium:temp temp.Motion[0] double 0.000015 run data get storage incendium:temp temp.Motion[0] 100000
execute store result storage incendium:temp temp.Motion[1] double 0.000015 run data get storage incendium:temp temp.Motion[1] 100000
execute store result storage incendium:temp temp.Motion[2] double 0.000015 run data get storage incendium:temp temp.Motion[2] 100000

data modify entity @s Motion set from storage incendium:temp temp.Motion

tag @s add in.speed_changed