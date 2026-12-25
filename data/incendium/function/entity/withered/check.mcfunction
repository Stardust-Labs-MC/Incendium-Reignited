
tag @s add in.checked


execute if score %withered_spawn in.config matches 1 if entity @s[type=wither_skeleton,predicate=incendium:biome/withered_forest,tag=!in.warrior,tag=!in.ruined_lab,tag=!in.director] unless predicate incendium:structure/fortress run function incendium:entity/withered/warrior
