$damage @s 7 incendium:thunder by @n[type=!#incendium:other,tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)]
data merge entity @s {Fire:50s}
$summon area_effect_cloud ~ ~ ~ {Duration:2,potion_contents:$(potion),potion_duration_scale:0.04,WaitTime:4,Radius:1}


# sound and visuals
particle minecraft:wax_off ~ ~1 ~ 0 0 0 40 100 normal @a[distance=..128]
particle minecraft:end_rod ~ ~1 ~ 0 0 0 0.6 100 normal @a[distance=..128]
playsound item.trident.thunder player @a[distance=..30] ~ ~ ~ 1 2

