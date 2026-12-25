
execute if score @s in.mob_phase_tick matches 20 run playsound minecraft:entity.ender_dragon.growl hostile @a[distance=..64] ~ ~ ~ 3 2 0

execute if score @s in.mob_phase_tick matches 20..25 run particle flame ~ ~1 ~ 0 0 0 .2 30 force @a[distance=..64]
execute if score @s in.mob_phase_tick matches 20..25 run particle flame ~ ~1 ~ 0 0 0 .4 30 force @a[distance=..64]


$execute if score @s in.mob_phase_tick matches 1..5 as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run rotate @s ~4 ~
$execute if score @s in.mob_phase_tick matches 6..15 as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run rotate @s ~16 ~
$execute if score @s in.mob_phase_tick matches 16..20 as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run rotate @s ~12 ~
$execute if score @s in.mob_phase_tick matches 21..25 as @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run rotate @s ~4 ~

execute if score @s in.mob_phase_tick matches 1..19 run tp @s @s


execute if score @s in.mob_phase_tick matches 20..25 run tp @s ~ ~-.03 ~

execute if score @s in.mob_phase_tick matches 40 run function incendium:inferno/boss/quad_laser/begin
execute if score @s in.mob_phase_tick matches 41 run scoreboard players set @s in.mob_phase_tick 100
