# Main Spites Echo



# data get the durability of the horn
execute if predicate incendium:holding/spites_echo/offhand store result score @s in.souls run data get entity @s equipment.offhand.components.minecraft:damage

# if on low durability every now and then slowly repair
execute if predicate incendium:tick/10 if predicate incendium:chance/1_percent unless score @s in.souls matches ..500 if predicate incendium:holding/spites_echo/offhand run item modify entity @s weapon.offhand incendium:repair_0.5

# data get the durability of the horn
execute if predicate incendium:holding/spites_echo/mainhand store result score @s in.souls run data get entity @s SelectedItem.components.minecraft:damage

# if on low durability every now and then slowly repair
execute if predicate incendium:tick/10 if predicate incendium:chance/1_percent unless score @s in.souls matches ..500 if predicate incendium:holding/spites_echo/mainhand run item modify entity @s weapon.mainhand incendium:repair_0.5

# holding audio and visuals
execute if score @s in.souls matches ..500 if predicate incendium:chance/10_percent run particle minecraft:soul ~ ~1 ~ 1.5 1.5 1.5 0.1 1 normal @a[distance=..128]
execute if score @s in.souls matches ..500 if predicate incendium:chance/10_percent run particle minecraft:soul_fire_flame ~ ~1 ~ 1.5 1.5 1.5 0.1 1 normal @a[distance=..128]
execute if score @s in.souls matches ..500 if predicate incendium:chance/10_percent run particle minecraft:trial_omen ~ ~1 ~ 1.5 1.5 1.5 0.1 1 normal @a[distance=..128]
execute if score @s in.souls matches ..500 if predicate incendium:chance/10_percent run playsound minecraft:ambient.soul_sand_valley.additions master @a[distance=..4] ~ ~ ~ 1 2
execute if score @s in.souls matches ..500 if predicate incendium:chance/10_percent run playsound minecraft:ambient.soul_sand_valley.mood master @a[distance=..4] ~ ~ ~ 1 2
execute if score @s in.souls matches ..500 if predicate incendium:chance/10_percent run playsound minecraft:particle.soul_escape master @a[distance=..4] ~ ~ ~ 1 1

scoreboard players reset @s in.souls