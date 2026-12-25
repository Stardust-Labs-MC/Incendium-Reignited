scoreboard players add @s in.mob_tick 1
execute on target run tag @s[distance=..80] add in.temp_target

execute if score @s in.mob_tick matches 201 run tellraw @a[tag=in.debug,distance=..64] [{"text":"Incendium: ","color":"#bf643d"},{"text":"[paratrooper diving]","color": "gray","italic": true}]

particle dust{color:[0.859,0.984,1.000],scale:1} ~ ~ ~ 0 0 0 1 1 normal @a[distance=..128]

execute if score @s in.mob_tick matches 201..207 run rotate @s ~ ~30

execute if score @s in.mob_tick matches 202 run playsound minecraft:entity.breeze.inhale player @a[distance=..64] ~ ~ ~ 1 1.2
execute if score @s in.mob_tick matches 202 run playsound minecraft:entity.phantom.flap player @a[distance=..64] ~ ~ ~ 1 1.4

execute if score @s in.mob_tick matches 205..240 store result entity @s Motion[2] double 0.1 run data get entity @s Motion[2] 1
execute if score @s in.mob_tick matches 205..240 store result entity @s Motion[0] double 0.1 run data get entity @s Motion[0] 1
execute if score @s in.mob_tick matches 201..204 run data modify entity @s Motion[1] set value -0.4
execute if score @s in.mob_tick matches 205..240 run data modify entity @s Motion[1] set value -1d


execute if score @s in.mob_tick matches 10 run data modify entity @s FallFlying set value 1b

###########

#face target
execute if score @s in.mob_tick matches 202..205 run tp @s ~ ~ ~ facing entity @n[type=!#incendium:other,tag=in.temp_target,distance=..80]



execute unless block ~ ~-1.5 ~ #incendium:air run function incendium:entity/castle/paratrooper/flight/sequence_dive_end

execute if score @s in.mob_tick matches 230 run scoreboard players set @s in.mob_tick 60
execute on target run tag @s[distance=..80] remove in.temp_target


