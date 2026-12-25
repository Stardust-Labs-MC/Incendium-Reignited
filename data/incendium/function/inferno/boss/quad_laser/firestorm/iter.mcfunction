# explodes if hits entity
execute positioned ~-0.05 ~-0.05 ~-0.05 as @n[tag=!in.hovering_inferno,type=!#incendium:other,predicate=!incendium:player/creative_spectator,dx=0] if score #distance in.fire_laser matches 10.. positioned ~-0.85 ~-0.85 ~-0.85 if entity @s[dx=0] run return run function incendium:inferno/boss/quad_laser/firestorm/hit

scoreboard players add #distance in.fire_laser 1

# fire trail
execute store result score #randomizer in.random run random value 1..100

## change directions/offset
#left
execute if score #distance in.fire_laser matches ..80 unless score #direction in.fire_laser matches ..-2 if score #randomizer in.random matches 1..30 if block ~ ~ ~ #incendium:air run scoreboard players remove #direction in.fire_laser 1
#right
execute if score #distance in.fire_laser matches ..80 unless score #direction in.fire_laser matches 2.. if score #randomizer in.random matches 31..60 if block ~ ~ ~ #incendium:air run scoreboard players add #direction in.fire_laser 1
scoreboard players reset #randomizer in.random

execute store result storage incendium:temp temp.direction float 0.2 run scoreboard players get #direction in.fire_laser
execute store result storage incendium:temp temp.direction_mini float 0.15 run scoreboard players get #direction in.fire_laser

execute if score #distance in.fire_laser matches 10.. if predicate incendium:chance/85_percent run function incendium:inferno/boss/quad_laser/firestorm/visuals with storage incendium:temp temp




# repats until if hits ground or expires then boom

execute if score #distance in.fire_laser matches ..80 positioned ^ ^ ^0.2 if block ~ ~ ~ #incendium:air run return run function incendium:inferno/boss/quad_laser/firestorm/iter

execute positioned ^ ^ ^ rotated ~ ~ if block ~ ~ ~ #incendium:air run return run function incendium:inferno/boss/quad_laser/firestorm/hit
