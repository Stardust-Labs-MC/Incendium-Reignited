# @s: player holding firestorm while not sneaking



# stick meta to stop right clicking {reset if loaded failed non spectral arrow while not sneaking}
execute if items entity @s[predicate=!incendium:holding/loaded_spectral_arrow/mainhand,predicate=incendium:holding/firestorm/mainhand] weapon.mainhand stick run item modify entity @s weapon.mainhand [{type:"minecraft:set_item",item:"crossbow"},{type:"minecraft:set_components",components:{charged_projectiles:[]}}]
execute if items entity @s[predicate=!incendium:holding/loaded_spectral_arrow/offhand,predicate=incendium:holding/firestorm/offhand] weapon.offhand stick run item modify entity @s weapon.offhand [{type:"minecraft:set_item",item:"crossbow"},{type:"minecraft:set_components",components:{charged_projectiles:[]}}]

# if loading while not sneaking
execute if entity @s[predicate=incendium:holding/loaded/mainhand,predicate=incendium:holding/firestorm/mainhand] unless score @s in.shots matches 1..4 run function incendium:item/firestorm/sneak
execute if entity @s[predicate=incendium:holding/loaded/offhand,predicate=incendium:holding/firestorm/offhand] unless score @s in.shots matches 1..4 run function incendium:item/firestorm/sneak

# stick meta to stop right clicking {reset if loaded successful spectral arrow while not sneaking}
execute if items entity @s[predicate=incendium:holding/loaded_spectral_arrow/mainhand,predicate=incendium:holding/firestorm/mainhand] weapon.mainhand stick run item modify entity @s weapon.mainhand [{type:"minecraft:set_item",item:"crossbow"},{type:"minecraft:set_components",components:{charged_projectiles:[]}}]
execute if items entity @s[predicate=incendium:holding/loaded_spectral_arrow/offhand,predicate=incendium:holding/firestorm/offhand] weapon.offhand stick run item modify entity @s weapon.offhand [{type:"minecraft:set_item",item:"crossbow"},{type:"minecraft:set_components",components:{charged_projectiles:[]}}]

