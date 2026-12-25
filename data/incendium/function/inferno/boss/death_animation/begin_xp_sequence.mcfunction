playsound entity.ender_dragon.death hostile @a[distance=..128] ~ ~ ~ 6 1.2

scoreboard players set @s in.mob_tick 80200

# experience / xp level count on defeation
scoreboard players set @s in.mob_event_count 20

data modify entity @s NoAI set value 1b

# player
advancement grant @a[distance=..32,gamemode=!spectator] only incendium:infernal_dunes/inferno/kill