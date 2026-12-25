# from: entity/mobs/init
# @s: toxic slime (Small)

data modify entity @s CustomName set value {translate:"incendium.mob.toxic.slime.name",fallback:"Toxic Slime","color":"green"}
team join in.toxic @s
tag @s add in.checked


data modify entity @s equipment set value {feet:{id:"minecraft:clock",count:1,components:{"minecraft:enchantments":{"incendium:technical/entity/toxic_slime":1}}}}
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.0,mainhand:0.0,offhand:0.0,body:0.0,}
data modify entity @s DeathLootTable set value 'incendium:entity/toxic_slime'


attribute @s movement_speed base set 1.1
attribute @s max_health base set 1
attribute @s burning_time base set 0
attribute @s gravity base set 0.08
attribute @s jump_strength base set 1.1
attribute @s fall_damage_multiplier base set 0
attribute @s follow_range base set 32
data modify entity @s Health set value 1
data modify entity @s PersistenceRequired set value true

effect give @s slow_falling infinite 0 true
effect give @s fire_resistance infinite 0 true
effect give @s speed infinite 1 true


# set home pos
execute as @s run scoreboard players set @s in.radius_home 40
function incendium:entity/home_pos/get_home
