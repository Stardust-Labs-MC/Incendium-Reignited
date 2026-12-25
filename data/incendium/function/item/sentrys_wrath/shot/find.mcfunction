# from: entity/other/main
# @s: sentry's wrath marker

# scorebords for lifetime and cd for the chain lightning trigger
scoreboard players add @s in.lifetime 1
scoreboard players remove @s[scores={in.spell_cd=1..}] in.spell_cd 1

# sounds and visuals
particle minecraft:dust{color:[0.0, 1.0, 1.0], scale:1.0} ~ ~ ~ .2 .2 .2 0.1 25 normal @a[distance=..128]
particle minecraft:dust{color:[0.0, 1.0, 1.0], scale:1.0} ~ ~ ~ 1.3 1.3 1.3 0.1 5 normal @a[distance=..128]
particle trial_spawner_detection_ominous ~ ~ ~ 1.1 1.1 1.1 0.1 2 normal @a[distance=..128]
particle wax_off ~ ~ ~ 1.5 1.5 1.5 1 2 normal @a[distance=..128]
execute if entity @s[tag=in.voltaic_enhanced] run particle block{block_state:"amethyst_cluster"} ~ ~ ~ 0.15 0.15 0.15 0 4 normal @a[distance=..128]

# move forward
tp @s[tag=!in.ragnarok_enhanced] ^ ^ ^0.35
tp @s[tag=in.ragnarok_enhanced] ^ ^ ^0.45



# loop until the attack ends or hit blocks/entity then go boom and trigger chain lightning every now and then
execute as @s[tag=!in.voltaic_enhanced] if block ~ ~ ~ #incendium:air if score @s in.lifetime matches 8..69 unless score @s in.spell_cd matches 1.. if predicate incendium:chance/25_percent run function incendium:item/sentrys_wrath/trigger
execute as @s[tag=in.voltaic_enhanced] if block ~ ~ ~ #incendium:air if score @s in.lifetime matches 8..69 unless score @s in.spell_cd matches 1.. if predicate incendium:chance/40_percent run function incendium:item/sentrys_wrath/trigger

execute if score @s in.lifetime matches 70.. run function incendium:item/sentrys_wrath/explode
execute unless block ~ ~ ~ #incendium:air run function incendium:item/sentrys_wrath/explode
execute if score @s in.lifetime matches 10.. if entity @n[type=!#incendium:other,predicate=!incendium:player/creative_spectator,dx=0] run function incendium:item/sentrys_wrath/explode
$execute if entity @s[tag=!in.voltaic_enhanced] if score @s in.lifetime matches 10.. if entity @n[tag=in.crystal_hit_box,tag=in.large,tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4),dx=0,type=interaction] run function incendium:item/sentrys_wrath/crystal/start with entity @s data

execute if score @s in.lifetime matches ..69 if block ~ ~ ~ #incendium:air run schedule function incendium:item/sentrys_wrath/shot/loop 2t replace
execute if score @s in.lifetime matches 70.. run return run kill @s
