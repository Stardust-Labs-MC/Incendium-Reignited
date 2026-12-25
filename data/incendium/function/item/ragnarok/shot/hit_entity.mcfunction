

# damage macro
$damage @s $(damage) incendium:thunder by @n[type=!#incendium:other,tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)]
data merge entity @s {Fire:60s}

# charge creeper
data modify entity @s[type=creeper] powered set value 1b
$execute if entity @s[type=creeper] run advancement grant @p[tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] only incendium:combat/overcharged

# if hit in storm cause lightning stike
execute if predicate incendium:is/storm run function incendium:entity/voltaic/spike_lightning

tag @s remove in.hit_tag



# sound and visuals
particle minecraft:wax_off ~ ~1 ~ 0 0 0 40 80 normal @a[distance=..128]
particle minecraft:end_rod ~ ~1 ~ 0 0 0 0.6 80 normal @a[distance=..128]
playsound item.trident.thunder player @a[distance=..30] ~ ~ ~ 1 2
