$damage @s $(damage) incendium:magic_fire by @n[type=!#incendium:other,tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)]
# Fire!
data merge entity @s {Fire:80}
tag @s remove in.trailblazer_target