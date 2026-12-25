

scoreboard players set #crytal in.fire_laser 1
scoreboard players add $max_distance in.dummy 10

$execute as @n[tag=in.crystal_hit_box,tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4),dx=0,type=interaction] at @s run function incendium:item/ragnarok/crystal/find_crystal with entity @s data

