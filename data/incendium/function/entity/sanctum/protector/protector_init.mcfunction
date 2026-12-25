
execute store result score @s in.random run random value 1..4

execute if score @s in.random matches 1..3 run data modify entity @s equipment.mainhand set value {id:"minecraft:iron_sword",count:1b,components:{enchantments:{sharpness:1}}}
execute if score @s in.random matches 4 run data modify entity @s equipment.mainhand set value {id:"minecraft:iron_spear",count:1b,components:{enchantments:{sharpness:1}}}
data modify entity @s equipment.offhand set value {id:"minecraft:shield", count:1b,components:{banner_patterns:[{"pattern": "minecraft:triangles_top","color": "yellow"},{"pattern": "minecraft:triangles_bottom","color": "yellow"},{"pattern": "minecraft:border","color": "yellow"},{"pattern": "minecraft:flower","color": "blue"},{"pattern": "minecraft:skull","color": "blue"},{"pattern": "minecraft:gradient_up","color": "yellow"}]}}
data modify entity @s CustomName set value {translate:"incendium.mob.sanctum.protector.name",fallback:"Sanctum Protector"}

attribute @s armor base set 5
attribute @s movement_speed base set 0.36
attribute @s attack_damage base set 3
data modify entity @s drop_chances set value {mainhand:0.300F,offhand:0.300F}
