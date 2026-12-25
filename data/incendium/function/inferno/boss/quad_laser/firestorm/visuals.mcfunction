





$particle minecraft:flame ^$(direction) ^ ^ 0.01 0.01 0.01 0.001 1 normal @a[distance=..128]


$particle minecraft:small_flame ^$(direction_mini) ^ ^ 0.01 0.01 0.01 0.001 1 normal @a[distance=..128]

# limesplatus fire branch
$execute if score #distance in.fire_laser matches ..70 if block ~ ~ ~ #incendium:air if predicate incendium:chance/15_percent positioned ^$(direction) ^ ^ run function incendium:item/firestorm/shot/tiny_branch_straight
