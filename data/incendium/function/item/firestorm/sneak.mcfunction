# @s: player holding firestorm while sneaking
# unloads the ammo to allow the player to add more to a max of 5 and plays sounds depending on the charge

# if loaded non spectral arrow then failure audio
execute if entity @s[predicate=incendium:holding/loaded/mainhand,predicate=incendium:holding/firestorm/mainhand,predicate=!incendium:holding/loaded_spectral_arrow/mainhand,predicate=!incendium:holding/firestorm/loaded_shot/mainhand] run return run function incendium:item/firestorm/wrong_arrow_main
execute if entity @s[predicate=incendium:holding/loaded/offhand,predicate=incendium:holding/firestorm/offhand,predicate=!incendium:holding/loaded_spectral_arrow/offhand,predicate=!incendium:holding/firestorm/loaded_shot/offhand] run return run function incendium:item/firestorm/wrong_arrow_off


# stick meta to stop right clicking {reset back to crossbow}
execute if items entity @s[predicate=incendium:holding/firestorm/mainhand] weapon.mainhand stick run item modify entity @s weapon.mainhand [{type:"minecraft:set_item",item:"crossbow"},{type:"minecraft:set_components",components:{charged_projectiles:[]}}]
execute if items entity @s[predicate=incendium:holding/firestorm/offhand,predicate=!incendium:holding/firestorm/mainhand] weapon.offhand stick run item modify entity @s weapon.offhand [{type:"minecraft:set_item",item:"crossbow"},{type:"minecraft:set_components",components:{charged_projectiles:[]}}]


## mainhand
# if loaded success full spectral arrow then increase shot score and play sound
execute if entity @s[predicate=incendium:holding/loaded_spectral_arrow/mainhand,predicate=incendium:holding/firestorm/mainhand] unless score @s in.shots matches 5.. run function incendium:item/firestorm/load_mainhand_shot

execute if entity @s[predicate=incendium:holding/loaded_spectral_arrow/mainhand,predicate=incendium:holding/firestorm/mainhand,scores={in.shots=1}] run playsound block.respawn_anchor.charge player @a[distance=..16] ~ ~ ~ 1 0.7
execute if entity @s[predicate=incendium:holding/loaded_spectral_arrow/mainhand,predicate=incendium:holding/firestorm/mainhand,scores={in.shots=2}] run playsound block.respawn_anchor.charge player @a[distance=..16] ~ ~ ~ 1 0.8
execute if entity @s[predicate=incendium:holding/loaded_spectral_arrow/mainhand,predicate=incendium:holding/firestorm/mainhand,scores={in.shots=3}] run playsound block.respawn_anchor.charge player @a[distance=..16] ~ ~ ~ 1 0.9
execute if entity @s[predicate=incendium:holding/loaded_spectral_arrow/mainhand,predicate=incendium:holding/firestorm/mainhand,scores={in.shots=4}] run playsound block.respawn_anchor.charge player @a[distance=..16] ~ ~ ~ 1 1.0
execute if entity @s[predicate=incendium:holding/loaded_spectral_arrow/mainhand,predicate=incendium:holding/firestorm/mainhand,scores={in.shots=5}] run playsound block.respawn_anchor.charge player @a[distance=..16] ~ ~ ~ 1 1.2


# stick meta to stop right clicking {turn to stick}
execute if entity @s[predicate=incendium:holding/loaded/mainhand,predicate=incendium:holding/firestorm/mainhand,predicate=incendium:is/sneaking] unless score @s in.shots matches 5.. run return run item modify entity @s weapon.mainhand [{type:"minecraft:set_item",item:"stick"},{type:"minecraft:set_components",components:{item_model:"crossbow"}}]





## offhand
# if loaded success full spectral arrow then increase shot score and play sound
execute if entity @s[predicate=incendium:holding/loaded_spectral_arrow/offhand,predicate=incendium:holding/firestorm/offhand,predicate=!incendium:holding/firestorm/mainhand] unless score @s in.shots matches 5.. run function incendium:item/firestorm/load_offhand_shot

execute if entity @s[predicate=incendium:holding/loaded_spectral_arrow/offhand,predicate=incendium:holding/firestorm/offhand,predicate=!incendium:holding/firestorm/mainhand,scores={in.shots=1}] run playsound block.respawn_anchor.charge player @a[distance=..16] ~ ~ ~ 1 0.7
execute if entity @s[predicate=incendium:holding/loaded_spectral_arrow/offhand,predicate=incendium:holding/firestorm/offhand,predicate=!incendium:holding/firestorm/mainhand,scores={in.shots=2}] run playsound block.respawn_anchor.charge player @a[distance=..16] ~ ~ ~ 1 0.8
execute if entity @s[predicate=incendium:holding/loaded_spectral_arrow/offhand,predicate=incendium:holding/firestorm/offhand,predicate=!incendium:holding/firestorm/mainhand,scores={in.shots=3}] run playsound block.respawn_anchor.charge player @a[distance=..16] ~ ~ ~ 1 0.9
execute if entity @s[predicate=incendium:holding/loaded_spectral_arrow/offhand,predicate=incendium:holding/firestorm/offhand,predicate=!incendium:holding/firestorm/mainhand,scores={in.shots=4}] run playsound block.respawn_anchor.charge player @a[distance=..16] ~ ~ ~ 1 1.0
execute if entity @s[predicate=incendium:holding/loaded_spectral_arrow/offhand,predicate=incendium:holding/firestorm/offhand,predicate=!incendium:holding/firestorm/mainhand,scores={in.shots=5}] run playsound block.respawn_anchor.charge player @a[distance=..16] ~ ~ ~ 1 1.2


# stick meta to stop right clicking {turn to stick}
execute if entity @s[predicate=incendium:holding/loaded/offhand,predicate=incendium:holding/firestorm/offhand,predicate=incendium:is/sneaking] unless score @s in.shots matches 5.. run item modify entity @s weapon.offhand [{type:"minecraft:set_item",item:"stick"},{type:"minecraft:set_components",components:{item_model:"crossbow"}}]


