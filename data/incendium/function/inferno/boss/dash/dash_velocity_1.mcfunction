
#data modify entity @s NoAI set value 1b

#movement
execute positioned 0.0 0.0 0.0 run tp @s ^ ^ ^1
execute positioned ~ ~3 ~ if block ^ ^ ^.5 #incendium:permeable run data modify storage incendium:temp temp.Motion set from entity @s Pos
tp @s ~ ~ ~
data modify entity @s Motion set from storage incendium:temp temp.Motion

