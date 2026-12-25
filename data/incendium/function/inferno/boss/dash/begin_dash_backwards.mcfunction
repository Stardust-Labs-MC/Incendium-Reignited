execute if entity @p[distance=..32,predicate=!incendium:player/creative_spectator] facing entity @p[distance=..32,predicate=!incendium:player/creative_spectator] feet run tp @s ~ ~ ~ facing ^ ^ ^-3

execute at @s run rotate @s ~ ~


function incendium:inferno/boss/dash/dash_particle
execute at @s run function incendium:inferno/boss/dash/dash_velocity_1