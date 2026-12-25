

scoreboard players set @s in.shield_cd 60
scoreboard players reset @s in.scarlet_rapier
playsound minecraft:block.copper_trapdoor.open player @s ~ ~ ~ 4 0.5
execute if predicate incendium:holding/scarlet_rapier/mainhand run item modify entity @s weapon.mainhand incendium:scarlet/end_parry
execute if predicate incendium:holding/scarlet_rapier/offhand unless predicate incendium:holding/scarlet_rapier/mainhand run item modify entity @s weapon.offhand incendium:scarlet/end_parry
