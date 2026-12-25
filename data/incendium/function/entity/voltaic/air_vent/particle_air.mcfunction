particle minecraft:white_smoke ~ ~9 ~ 1.4 4.5 1.4 .01 5 normal @a[distance=..128]

particle minecraft:effect ~ ~9 ~ 1.4 4.5 1.4 .0 2 normal @a[distance=..128]
particle minecraft:small_gust ~ ~0.1 ~ .9 .3 .9 0 3 normal @a[distance=..128]


#####################
$execute if predicate incendium:chance/50_percent run particle minecraft:poof $(x) $(y) $(z) ~ ~1000000000000000 ~ 0.0000000000000006 0 normal @a[distance=..128]

