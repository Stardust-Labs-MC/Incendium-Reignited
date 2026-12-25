
# delay shot to need 3 before shooting and lower speed while charging to mimic a player charging the bow
scoreboard players add @s in.idle 1
attribute @s movement_speed base set 0.1

execute if score @s in.idle matches 1 run playsound minecraft:entity.evoker.prepare_summon player @a[distance=..24] ~ ~ ~ 1.5 1.2 0.7

execute if score @s in.idle matches 2 run playsound minecraft:entity.evoker.prepare_summon player @a[distance=..24] ~ ~ ~ 1.5 1.3 0.7

execute if score @s in.idle matches ..2 run return run stopsound @a[distance=..24] player entity.arrow.shoot

attribute @s movement_speed base reset

# hard set the entity ragnarok charge
scoreboard players set @s in.ragnarok 60