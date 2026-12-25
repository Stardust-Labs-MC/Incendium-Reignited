


execute store result score @s in.random run random value 1..12

execute if score @s in.random matches 1..6 run function incendium:admin/summon/toxic_heap/toxic_slime_small
execute if score @s in.random matches 7..10 run function incendium:admin/summon/toxic_heap/toxic_slime_medium
execute if score @s in.random matches 11..12 run function incendium:admin/summon/toxic_heap/toxic_slime_large

scoreboard players reset @s in.random

execute positioned ~ ~ ~ as @n[type=slime,tag=in.toxic_slime,distance=..3,nbt={PersistenceRequired:true}] run data modify entity @s PersistenceRequired set value false
