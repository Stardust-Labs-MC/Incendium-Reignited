
scoreboard players add $raycast_run in.storage 1

particle flame ~ ~1 ~ 0 0 0 0 1 force @a[distance=..128]


$execute unless entity @n[type=marker,tag=in.inferno_target_location,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=..8] run function incendium:inferno/boss/return_to_center/raycast_far with entity @s data

$execute if predicate incendium:chance/10_percent run tp @s ~ ~ ~ facing entity @n[type=marker,tag=in.inferno_target_location,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=..48]

execute at @s run tp @s ~ ~ ~

$execute at @s unless entity @n[type=marker,tag=in.inferno_target_location,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=..2] unless score $raycast_run in.storage >= $raycast_run_limit in.storage positioned ^ ^ ^.4 run function incendium:inferno/boss/return_to_center/raycast with entity @s data