# from ./using
# on_update



# update sounds for different charge levels
execute if entity @s[scores={in.ragnarok=20}] run playsound minecraft:entity.evoker.prepare_summon player @a[distance=..16] ~ ~ ~ 1.5 1.2

execute if entity @s[scores={in.ragnarok=40}] run playsound minecraft:entity.evoker.prepare_summon player @a[distance=..16] ~ ~ ~ 1.5 1.3

execute if entity @s[scores={in.ragnarok=60}] run playsound minecraft:entity.evoker.prepare_summon player @a[distance=..16] ~ ~ ~ 1.5 1.45

execute if entity @s[scores={in.ragnarok=80}] run playsound minecraft:entity.evoker.prepare_summon player @a[distance=..16] ~ ~ ~ 1.5 1.65

execute if entity @s[scores={in.ragnarok=99}] run playsound minecraft:entity.evoker.prepare_summon player @a[distance=..16] ~ ~ ~ 1.5 2
execute if entity @s[scores={in.ragnarok=99}] run playsound minecraft:item.trident.return player @s ~ ~ ~ 1 2
execute if entity @s[scores={in.ragnarok=99}] run playsound minecraft:item.trident.return player @s ~ ~ ~ 1 2
