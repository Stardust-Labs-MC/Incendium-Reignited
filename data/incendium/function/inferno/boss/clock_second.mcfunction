
# if positioned high up (3 blocks)
$execute if score @s in.mob_exist_time matches 3.. if predicate incendium:chance/50_percent if entity @s[tag=!in.hovering_inferno_in_attack] positioned as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] positioned ~-13 ~3 ~-13 as @n[distance=..32,type=blaze,tag=in.hovering_inferno,dy=8,dz=26,dx=26] at @s run function incendium:inferno/boss/ground_strike/begin

#im too far away!
#teleport back to center
$execute if entity @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=20..48] run function incendium:inferno/boss/return_to_center/initiate with entity @s data

    # if positioned too high up (8 blocks), teleport back to center
    $execute if score @s in.mob_exist_time matches 3.. if predicate incendium:chance/75_percent if entity @s[tag=!in.hovering_inferno_in_attack] positioned as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] positioned ~-13 ~8 ~-13 as @n[distance=..32,type=blaze,tag=in.hovering_inferno,dy=8,dz=26,dx=26] at @s run function incendium:inferno/boss/return_to_center/initiate with entity @s data


# SET TO DEATH ANIMATION if it hadnt or got overrided somehow
execute unless items entity @s weapon.* totem_of_undying unless score @s in.mob_tick matches 80000.. run function incendium:inferno/boss/death_animation/begin with entity @s data