data modify entity @s Motion[1] set value 0.5d
execute if entity @s[tag=in.paratrooper_player_above] run data modify entity @s Motion[1] set value 2d
playsound entity.firework_rocket.launch hostile @a[distance=..64] ~ ~ ~ 2 1 0.2
data modify entity @s FallFlying set value 1b
