


execute store result entity @s data.color1 double 0.1 run random value 0..10
execute store result entity @s data.color2 double 0.1 run random value 0..10
execute store result entity @s data.color3 double 0.1 run random value 0..10

execute store result score @s in.random run random value 1..5
execute if score @s in.random matches 1 run attribute @s scale base set 0.6
execute if score @s in.random matches 2 run attribute @s scale base set 0.8
execute if score @s in.random matches 4 run attribute @s scale base set 1.25
execute if score @s in.random matches 5 run attribute @s scale base set 1.5

execute if predicate incendium:biome/crimson run function incendium:entity/spirit/random/crimson
execute if predicate incendium:biome/warped run function incendium:entity/spirit/random/warped

execute if predicate incendium:biome/soul_sand run function incendium:entity/spirit/random/soul_sand
