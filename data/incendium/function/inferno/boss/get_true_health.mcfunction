


execute store result score @s in.mob_health run data get entity @s Health
execute store result score @s in.max_health run attribute @s max_health get
scoreboard players operation @s in.damage = @s in.max_health
scoreboard players operation @s in.damage -= @s in.mob_health
scoreboard players operation @s in.inferno_health -= @s in.damage
execute if score @s in.inferno_health > #1024 in.constants unless score @s in.mob_health = @s in.max_health store result entity @s Health float 1 run scoreboard players get @s in.inferno_health

