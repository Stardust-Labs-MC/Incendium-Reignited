# execute store result score @s in.castle_piglins_left if entity @e[distance=..96,type=#incendium:piglins,tag=in.castle]

# execute if score @s in.castle_piglins_left matches ..10 run title @a[distance=..96] actionbar [{"score":{"name":"@s","objective":"in.castle_piglins_left"},"color":"#df0123"},{"translate":" Piglins left"}]
# execute if score @s in.castle_piglins_left matches ..10 at @a[distance=..96] run playsound minecraft:event.mob_effect.trial_omen ambient @p[distance=..0.5] ~ ~ ~ .5 1.2