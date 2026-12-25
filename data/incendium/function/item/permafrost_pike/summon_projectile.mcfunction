# from: function/item/permafrost_pike/piercing_frostbite
# @s: snowball entity

summon snowball ~ ~ ~ {Tags:[in.chilling_snowball]}

data modify entity @n[tag=in.chilling_snowball,distance=..1,type=snowball] Owner set from entity @s UUID
execute as @n[tag=in.chilling_snowball,distance=..1,type=snowball] run function incendium:item/permafrost_pike/projectile_throw

particle snowflake ~ ~ ~ 0.0 0.0 0.0 0.3 25 normal @a[distance=..128]
playsound entity.player.hurt_freeze player @a[distance=..15] ~ ~ ~ 1.5 1

