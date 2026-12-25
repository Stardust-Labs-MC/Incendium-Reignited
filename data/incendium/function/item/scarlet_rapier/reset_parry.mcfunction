
playsound minecraft:block.metal_pressure_plate.click_off player @s ~ ~ ~ 0.8 1.8
execute if predicate incendium:holding/scarlet_rapier/mainhand unless predicate incendium:holding/scarlet_rapier/mainhand_parry run item modify entity @s weapon.mainhand incendium:scarlet/reset_parry
execute if predicate incendium:holding/scarlet_rapier/offhand unless predicate incendium:holding/scarlet_rapier/offhand_parry run item modify entity @s weapon.offhand incendium:scarlet/reset_parry
