

execute rotated ~ ~ positioned ^ ^-3.8 ^2 rotated ~ -90 run particle soul_fire_flame ~ ~-1 ~ ^ ^ ^10000000000000000000000000000 0.000000000000000000000000000030 0 normal @a[distance=..128]
execute rotated ~180 ~ positioned ^ ^-3.8 ^2 rotated ~ -90 run particle soul_fire_flame ~ ~-1 ~ ^ ^ ^10000000000000000000000000000 0.000000000000000000000000000030 0 normal @a[distance=..128]
$execute if predicate incendium:chance/50_percent rotated $(xz) $(y) run particle minecraft:end_rod ^ ^$(height) ^5 ^ ^ ^-1000000000000000000000 .0000000000000000000006 0 normal @a[distance=..128]
rotate @s ~6 ~
