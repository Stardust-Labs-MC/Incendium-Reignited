

execute store result score @s in.random run random value 1..100


execute if score @s in.random matches 11..30 run item replace entity @s weapon.mainhand with golden_sword
execute if score @s in.random matches 31..50 run item replace entity @s weapon.mainhand with golden_spear
execute if score @s in.random matches 51..70 run item replace entity @s weapon.mainhand with golden_axe
execute if score @s in.random matches 71..90 run item replace entity @s weapon.mainhand with crossbow

execute if score @s in.random matches 1..90 run tag @s add in.spirit_piglin
execute if score @s in.random matches 1..90 store result score @s in.random run random value 1..90
execute if score @s in.random matches 1..10 run data modify entity @s data.soundevent set value "entity.piglin.ambient"
execute if score @s in.random matches 11..20 run data modify entity @s data.soundevent set value "entity.piglin.angry"
execute if score @s in.random matches 21..30 run data modify entity @s data.soundevent set value "entity.piglin.celebrate"
execute if score @s in.random matches 31..40 run data modify entity @s data.soundevent set value "entity.piglin.hurt"
execute if score @s in.random matches 41..50 run data modify entity @s data.soundevent set value "entity.piglin.death"
execute if score @s in.random matches 51..60 run data modify entity @s data.soundevent set value "entity.piglin.retreat"
execute if score @s in.random matches 61..70 run data modify entity @s data.soundevent set value "entity.piglin.jealous"
execute if score @s in.random matches 71..80 run data modify entity @s data.soundevent set value "entity.piglin.admiring_item"
execute if score @s in.random matches 81..90 run data modify entity @s data.soundevent set value "entity.piglin_brute.ambient"

execute if score @s in.random matches 91..100 run item replace entity @s weapon.mainhand with stone_sword
execute if score @s in.random matches 91..100 run tag @s add in.spirit_wither_skeleton
execute if score @s in.random matches 91..100 run data modify entity @s data.soundevent set value "entity.wither_skeleton.ambient"

scoreboard players reset @s in.random