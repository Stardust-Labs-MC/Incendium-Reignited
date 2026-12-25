# @s: player using ragnarok

# increase score while holding charge
execute unless entity @s[scores={in.ragnarok=101..}] run scoreboard players add @s in.ragnarok 1

# particles if fully charged
execute if entity @s[scores={in.ragnarok=100..}] anchored eyes run particle minecraft:electric_spark ^ ^ ^-0.3 0.5 1 0.5 0.2 2 normal @a[distance=..128]

# update sounds for different charge levels
execute if entity @s[scores={in.ragnarok=..100}] run function incendium:item/ragnarok/update

# reset use advancement
advancement revoke @s only incendium:technical/using/ragnarok using
