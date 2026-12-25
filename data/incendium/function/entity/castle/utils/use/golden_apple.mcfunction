particle minecraft:item{item:golden_apple} ~ ~1.125 ~ 0.1 0.1 0.1 0.05 30 normal @a[distance=..128]
playsound minecraft:entity.generic.eat hostile @a[distance=..12] ~ ~ ~ 1 0.7 0.2
playsound minecraft:entity.player.burp hostile @a[distance=..12] ~ ~ ~ 1 0.9 0.2
effect give @s regeneration 6 1
effect give @s absorption 120 0
swing @s offhand
tag @s remove in.golden_apple
tag @s remove in.offhand_item
tag @s remove in.choose_action

attribute @s minecraft:movement_speed base reset
execute store result score @s in.mob_health run data get entity @s Health


data remove entity @s equipment.offhand