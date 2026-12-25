
#direction of dash

    rotate @s ~ -20
    execute store result score @s in.random run random value 1..6

    #chance to face more up
    execute if score @s in.random matches 2 run rotate @s ~ -30

    #chance to face straight up
    execute if score @s in.random matches 3 run rotate @s ~ -80
    
    #chance to face straight down
    execute if score @s in.random matches 4 run rotate @s ~ 15

    #chance to face arena
    $execute if score @s in.random matches 5 run tp @s ~ ~ ~ facing entity @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=..60]

    #chance to facing away from player
    execute if score @s in.random matches 6 if entity @p[distance=..32,predicate=!incendium:player/creative_spectator] facing entity @p[distance=..32,predicate=!incendium:player/creative_spectator] feet run tp @s ~ ~ ~ facing ^ ^ ^-3


function incendium:inferno/boss/dash/dash_particle
execute at @s run function incendium:inferno/boss/dash/dash_velocity_1
execute if predicate incendium:chance/25_percent at @s run function incendium:inferno/boss/dash/dash_velocity_2