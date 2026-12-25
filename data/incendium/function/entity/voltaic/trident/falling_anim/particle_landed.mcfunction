

execute rotated ~90 ~ positioned ^ ^-1.8 ^2 if block ~ ~ ~ #lightning_rods rotated ~ 90 run particle soul_fire_flame ~ ~-1 ~ ^ ^ ^10000000000000000000000000000 0.000000000000000000000000000030 0 normal @a[distance=..128]
execute rotated ~180 ~ positioned ^ ^-1.8 ^2 if block ~ ~ ~ #lightning_rods rotated ~ 90 run particle soul_fire_flame ~ ~-1 ~ ^ ^ ^10000000000000000000000000000 0.000000000000000000000000000030 0 normal @a[distance=..128]
execute rotated ~270 ~ positioned ^ ^-1.8 ^2 if block ~ ~ ~ #lightning_rods rotated ~ 90 run particle soul_fire_flame ~ ~-1 ~ ^ ^ ^10000000000000000000000000000 0.000000000000000000000000000030 0 normal @a[distance=..128]
execute rotated ~ ~ positioned ^ ^-1.8 ^2 if block ~ ~ ~ #lightning_rods rotated ~ 90 run particle soul_fire_flame ~ ~-1 ~ ^ ^ ^10000000000000000000000000000 0.000000000000000000000000000030 0 normal @a[distance=..128]
$execute positioned ^ ^1 ^ if predicate incendium:chance/25_percent rotated $(xz) $(y) run particle minecraft:end_rod ^ ^$(height) ^5 ^ ^ ^-1000000000000000000000 .0000000000000000000006 0 normal @a[distance=..128]
