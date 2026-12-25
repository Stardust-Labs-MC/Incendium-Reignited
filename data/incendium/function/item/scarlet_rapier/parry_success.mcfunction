
function incendium:item/scarlet_rapier/effect


scoreboard players set @s in.shield_cd 60
playsound minecraft:entity.experience_orb.pickup player @a[distance=..6] ~ ~ ~ 2 0.75
execute if predicate incendium:holding/scarlet_rapier/mainhand run item modify entity @s weapon.mainhand incendium:scarlet/end_parry
execute if predicate incendium:holding/scarlet_rapier/offhand unless predicate incendium:holding/scarlet_rapier/mainhand run item modify entity @s weapon.offhand incendium:scarlet/end_parry
