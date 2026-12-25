

function incendium:item/firestorm/check_shots



execute unless predicate incendium:is/sneaking run function incendium:item/firestorm/not_sneaking

execute if predicate incendium:is/sneaking unless score @s in.shots matches 5.. run function incendium:item/firestorm/sneak

execute if predicate incendium:tick/10 run function incendium:item/firestorm/visual

execute if predicate incendium:tick/200 run function incendium:item/firestorm/show_display


# if holding shots then reload
execute unless predicate incendium:is/sneaking if entity @s[predicate=!incendium:holding/firestorm/loaded_shot/mainhand,predicate=incendium:holding/firestorm/mainhand] if score @s in.shots matches 1.. run item modify entity @s weapon.mainhand incendium:load_firestorm
execute unless predicate incendium:is/sneaking if entity @s[predicate=!incendium:holding/firestorm/loaded_shot/offhand,predicate=incendium:holding/firestorm/offhand,predicate=!incendium:holding/firestorm/mainhand] if score @s in.shots matches 1.. run item modify entity @s weapon.offhand incendium:load_firestorm
execute if predicate incendium:is/sneaking if entity @s[predicate=!incendium:holding/firestorm/loaded_shot/mainhand,predicate=incendium:holding/firestorm/mainhand] if score @s in.shots matches 5.. run item modify entity @s weapon.mainhand incendium:load_firestorm
execute if predicate incendium:is/sneaking if entity @s[predicate=!incendium:holding/firestorm/loaded_shot/offhand,predicate=incendium:holding/firestorm/offhand,predicate=!incendium:holding/firestorm/mainhand] if score @s in.shots matches 5.. run item modify entity @s weapon.offhand incendium:load_firestorm

scoreboard players reset @s in.shots