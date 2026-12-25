# @s: player holding sentrys wrath


execute unless entity @s[scores={in.item_cd=1..}] run particle minecraft:dust{color:[0.0, 0.7, 1.0], scale:1.0} ~ ~1 ~ 0.6 0.6 0.6 0 3 normal @a[distance=..128]
execute unless entity @s[scores={in.item_cd=1..}] run particle wax_off ~ ~ ~ 1.5 1.5 1.5 1 1 normal @a[distance=..128]
execute if entity @s[scores={in.item_cd=1..}] run particle minecraft:dust{color:[1.0, 0.2, 0.0], scale:1.0} ~ ~1 ~ 0.6 0.6 0.6 0 4 normal @a[distance=..128]

# ready sound
playsound minecraft:block.respawn_anchor.charge player @s[scores={in.item_cd=1}] ~ ~ ~ 2 2

