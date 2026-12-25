
tag @s add in.dune_blaze
tag @s add in.checked

data modify entity @s CustomName set value {translate:"incendium.mob.desert_blaze.name",fallback:"Dune Blaze"}
data modify entity @s CustomNameVisible set value false
data modify entity @s DeathLootTable set value "incendium:entity/dune_blaze"
data modify entity @s equipment set value {feet:{id:"minecraft:clock",count:1,components:{"minecraft:enchantments":{"incendium:technical/entity/dune_blaze":1}}}}
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.0,mainhand:0.0,offhand:0.0,body:0.0,}

team join in.noname @s

attribute @s minecraft:follow_range base set 16
attribute @s minecraft:movement_speed base set 0.45
attribute @s minecraft:attack_damage base set 5
attribute @s minecraft:scale base set 0.70
