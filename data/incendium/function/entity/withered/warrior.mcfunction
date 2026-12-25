# @s: withered skeleton


tag @s add in.checked
tag @s add in.withered_skeleton
data modify entity @s CustomName set value {translate:"incendium.mob.withered.headless.name",fallback:"Headless Warrior"}
data modify entity @s DeathLootTable set value 'incendium:entity/withered_skeleton'
attribute @s movement_speed base set 0.16
team join in.noname @s


data remove entity @s equipment

execute if predicate incendium:chance/50_percent run data modify entity @s equipment set value {mainhand:{count:1b, id:"minecraft:stone_sword"}}


