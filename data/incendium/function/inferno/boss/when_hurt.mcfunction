execute if items entity @s weapon.* totem_of_undying if predicate incendium:chance/10_percent run function incendium:inferno/boss/dash/begin_dash_random with entity @s data

playsound entity.blaze.hurt hostile @a[distance=..20] ~ ~ ~ .7 .7
playsound minecraft:block.netherite_block.break hostile @a[distance=..20] ~ ~ ~ 1 .7



# extremely low health final panic
execute if items entity @s weapon.* totem_of_undying if predicate incendium:tick/2 if score @s in.mob_health_percent matches ..50 run data modify entity @s data.tp_distance set value 100
execute if items entity @s weapon.* totem_of_undying if predicate incendium:tick/2 if score @s in.mob_health_percent matches ..50 run data modify entity @s data.temp_posy set value 20
execute if items entity @s weapon.* totem_of_undying if predicate incendium:tick/2 if score @s in.mob_health_percent matches ..50 run function incendium:inferno/boss/return_to_center/random_arena_teleport with entity @s data
execute unless items entity @s weapon.* totem_of_undying unless score @s in.mob_tick matches 80000.. run function incendium:inferno/boss/death_animation/begin with entity @s data