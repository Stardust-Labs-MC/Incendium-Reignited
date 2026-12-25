# @s: pyre ghastling 

data modify entity @s CustomName set value {translate:"incendium.mob.quartz.pyre_ghastling.name",fallback:"Pyre Ghastling"}
data modify entity @s CustomNameVisible set value false
data modify entity @s PersistenceRequired set value 1b
data modify entity @s equipment.feet set value {"id":"minecraft:fire_charge",count:1,components:{"minecraft:enchantments":{"incendium:technical/entity/pyre_ghastling":1}}}
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.0,mainhand:0.0,offhand:0.0,body:0.0,}

attribute @s minecraft:burning_time base set 0

data modify entity @s[tag=in.burning] Silent set value true
data modify entity @s[tag=in.burning] DeathLootTable set value "minecraft:entities/ghast"
scoreboard players set @s[tag=in.burning] in.spell 403
scoreboard players set @s in.storage 0
attribute @s[tag=in.burning] minecraft:flying_speed base set 0

tag @s[tag=in.burning] add in.baby
tag @s add in.checked

