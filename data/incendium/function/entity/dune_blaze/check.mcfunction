
tag @s add in.checked


execute if score %dune_blaze_spawn in.config matches 1 if entity @s[type=blaze,predicate=incendium:biome/infernal_dunes,tag=!in.sentry] unless predicate incendium:structure/fortress run function incendium:entity/dune_blaze/init
