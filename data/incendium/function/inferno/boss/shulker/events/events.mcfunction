scoreboard players add @s in.mob_tick 1

execute if score @s in.mob_tick matches 7001 run function incendium:inferno/boss/dash/begin_dash_to_pivot with entity @s data

#paricle signal

execute if score @s in.mob_tick matches 7021..7040 run particle ominous_spawning ~ ~1 ~ 0 0 0 10 2 force @a[distance=..32]
execute if score @s in.mob_tick matches 7021..7060 if predicate incendium:tick/2 run function incendium:inferno/boss/shulker/star/summon {type:1,size:80}


$execute if score @s in.mob_tick matches 7001..7040 unless entity @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=..1] facing entity @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=..32] feet run tp @s ^ ^ ^.5

execute if score @s in.mob_tick matches 7040 run data modify entity @s NoAI set value 1b


execute if score @s in.mob_tick matches 7030 run playsound block.bell.resonate hostile @a[distance=..64] ~ ~ ~ 2 1.2
execute if score @s in.mob_tick matches 7001..7060 run particle wax_off ~ ~1 ~ 0 0 0 10 2 force @a[distance=..32]
execute if score @s in.mob_tick matches 7060 run function incendium:inferno/boss/shulker/init

execute if score @s in.mob_tick matches 7100 run function incendium:inferno/boss/shulker/events/end

