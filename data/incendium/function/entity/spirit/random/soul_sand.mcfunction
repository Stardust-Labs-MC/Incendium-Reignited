

execute store result score @s in.random run random value 1..100


execute if score @s in.random matches 1..20 run item replace entity @s weapon.mainhand with air
execute if score @s in.random matches 21..90 run item replace entity @s weapon.mainhand with crossbow

execute if score @s in.random matches 1..90 run tag @s add in.spirit_skeleton
execute if score @s in.random matches 1..90 store result score @s in.random run random value 1..90
execute if score @s in.random matches 1..30 run data modify entity @s data.soundevent set value "entity.skeleton.ambient"
execute if score @s in.random matches 31..60 run data modify entity @s data.soundevent set value "entity.skeleton.hurt"
execute if score @s in.random matches 61..90 run data modify entity @s data.soundevent set value "entity.skeleton.death"

execute if score @s in.random matches 91..100 run item replace entity @s weapon.mainhand with stone_sword
execute if score @s in.random matches 91..100 run tag @s add in.spirit_wither_skeleton
execute if score @s in.random matches 91..100 run data modify entity @s data.soundevent set value "entity.wither_skeleton.ambient"

scoreboard players reset @s in.random