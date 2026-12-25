

data modify storage incendium:temp temp.shots set value 0

execute if predicate incendium:holding/firestorm/mainhand if predicate incendium:holding/firestorm/mainhand_1shots run data modify storage incendium:temp temp.shots set value 1
execute if predicate incendium:holding/firestorm/mainhand if predicate incendium:holding/firestorm/mainhand_2shots run data modify storage incendium:temp temp.shots set value 2
execute if predicate incendium:holding/firestorm/mainhand if predicate incendium:holding/firestorm/mainhand_3shots run data modify storage incendium:temp temp.shots set value 3
execute if predicate incendium:holding/firestorm/mainhand if predicate incendium:holding/firestorm/mainhand_4shots run data modify storage incendium:temp temp.shots set value 4
execute if predicate incendium:holding/firestorm/mainhand if predicate incendium:holding/firestorm/mainhand_5shots run data modify storage incendium:temp temp.shots set value 5

execute if predicate incendium:holding/firestorm/offhand unless predicate incendium:holding/firestorm/mainhand if predicate incendium:holding/firestorm/offhand_1shots run data modify storage incendium:temp temp.shots set value 1
execute if predicate incendium:holding/firestorm/offhand unless predicate incendium:holding/firestorm/mainhand if predicate incendium:holding/firestorm/offhand_2shots run data modify storage incendium:temp temp.shots set value 2
execute if predicate incendium:holding/firestorm/offhand unless predicate incendium:holding/firestorm/mainhand if predicate incendium:holding/firestorm/offhand_3shots run data modify storage incendium:temp temp.shots set value 3
execute if predicate incendium:holding/firestorm/offhand unless predicate incendium:holding/firestorm/mainhand if predicate incendium:holding/firestorm/offhand_4shots run data modify storage incendium:temp temp.shots set value 4
execute if predicate incendium:holding/firestorm/offhand unless predicate incendium:holding/firestorm/mainhand if predicate incendium:holding/firestorm/offhand_5shots run data modify storage incendium:temp temp.shots set value 5


execute store result score @s in.shots run data get storage incendium:temp temp.shots



