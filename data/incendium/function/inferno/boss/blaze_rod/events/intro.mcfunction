
execute if score @s in.mob_tick matches 5010..5013 at @s run rotate @s ~10 ~
execute if score @s in.mob_tick matches 5016..5024 at @s run rotate @s ~20 ~
execute if score @s in.mob_tick matches 5025..5028 at @s run rotate @s ~10 ~

#roar
execute if score @s in.mob_tick matches 5020 run playsound minecraft:entity.ender_dragon.growl hostile @a[distance=..64] ~ ~ ~ 3 2 0
execute if score @s in.mob_tick matches 5020..5022 run particle flame ~ ~1 ~ 0 0 0 .2 30 force @a[distance=..64]
execute if score @s in.mob_tick matches 5020..5022 run particle flame ~ ~1 ~ 0 0 0 .4 30 force @a[distance=..64]



#disable ai
execute if score @s in.mob_tick matches 5030 run data modify entity @s NoAI set value 1b
execute if score @s in.mob_tick matches 5030 run playsound minecraft:event.mob_effect.trial_omen hostile @a[distance=..128] ~ ~ ~ 111 .5
