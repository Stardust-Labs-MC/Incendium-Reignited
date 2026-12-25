


execute store result score @s in.random run random value 1..6


execute if score @s in.random matches 1 run playsound entity.sulfur_cube.eject hostile @a[distance=..16] ~ ~ ~ 1.6 0.5
execute if score @s[tag=in.toxic_slime_small] in.random matches 2 run playsound entity.sulfur_cube.death hostile @a[distance=..16] ~ ~ ~ 1.6 0.5
execute if score @s[tag=!in.toxic_slime_small] in.random matches 2 run playsound entity.small_sulfur_cube.death hostile @a[distance=..16] ~ ~ ~ 1.6 0.5
execute if score @s[tag=in.toxic_slime_small] in.random matches 3 run playsound entity.sulfur_cube.hurt hostile @a[distance=..16] ~ ~ ~ 1.6 0.5
execute if score @s[tag=!in.toxic_slime_small] in.random matches 3 run playsound entity.small_sulfur_cube.hurt hostile @a[distance=..16] ~ ~ ~ 1.6 0.5
execute if score @s in.random matches 4 run playsound entity.sulfur_cube.jump hostile @a[distance=..16] ~ ~ ~ 1.6 0.5
execute if score @s[tag=in.toxic_slime_small] in.random matches 5 run playsound entity.small_sulfur_cube.squish hostile @a[distance=..16] ~ ~ ~ 1.6 0.5
execute if score @s[tag=!in.toxic_slime_small] in.random matches 5 run playsound entity.sulfur_cube.squish hostile @a[distance=..16] ~ ~ ~ 1.6 0.5
execute if score @s in.random matches 6 run playsound entity.sulfur_cube.absorb hostile @a[distance=..16] ~ ~ ~ 1.6 0.5
execute if score @s[tag=in.toxic_slime_small] in.random matches 7 run playsound entity.small_sulfur_cube.jump hostile @a[distance=..16] ~ ~ ~ 1.6 0.5
execute if score @s[tag=!in.toxic_slime_small] in.random matches 7 run playsound entity.sulfur_cube.jump hostile @a[distance=..16] ~ ~ ~ 1.6 0.5

scoreboard players reset @s in.random