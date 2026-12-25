

execute positioned ~-0.05 ~-0.05 ~-0.05 as @n[type=!#incendium:other,tag=!in.hit_tag,predicate=!incendium:player/creative_spectator,dx=0] positioned ~-0.85 ~-0.85 ~-0.85 if entity @s[dx=0] run tag @s add in.hit_tag
$execute unless score #crytal in.fire_laser matches 1 if entity @n[tag=in.crystal_hit_box,tag=in.large,tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4),dx=0,type=interaction] run function incendium:item/ragnarok/crystal/start with storage incendium:temp temp
$execute unless score #wrath in.fire_laser matches 1 as @n[tag=in.sentrys_wrath,tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4),distance=..0.75,type=marker] run function incendium:item/ragnarok/wrath/enhance

scoreboard players add #distance in.fire_laser 1

# visuals
function incendium:item/ragnarok/shot/ray_visuals

# execute if block was hit and if fully charged then cause lightning
execute positioned ^ ^ ^0.2 unless block ~ ~ ~ #incendium:air positioned ^ ^ ^-0.3 run function incendium:item/ragnarok/shot/hit_block_main
execute if score @s in.ragnarok matches 100.. positioned ^ ^ ^0.2 unless block ~ ~ ~ #incendium:air positioned ^ ^ ^-0.2 run function incendium:entity/voltaic/spike_lightning


execute if score #distance in.fire_laser matches ..70 if predicate incendium:chance/4_percent positioned ^ ^ ^0.2 rotated ~ ~ if block ~ ~ ~ #incendium:air run function incendium:item/ragnarok/shot/branch
execute if score #distance in.fire_laser matches 70.. if predicate incendium:chance/20_percent positioned ^ ^ ^0.2 rotated ~ ~ if block ~ ~ ~ #incendium:air run function incendium:item/ragnarok/shot/branch
scoreboard players set #distance2 in.fire_laser 0

execute if score #distance in.fire_laser <= $max_distance in.dummy positioned ^ ^ ^0.2 rotated ~ ~ if block ~ ~ ~ #incendium:air run return run function incendium:item/ragnarok/shot/ray with storage incendium:temp temp
execute if score #crytal in.fire_laser matches 1 run function incendium:item/voltaic_trident/hit_summon
