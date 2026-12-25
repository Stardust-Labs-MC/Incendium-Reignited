
#summoning animation
execute unless entity @s[tag=in.charm_standstill] run function incendium:inferno/spawning/nether_star/entity_active

# if summoned from losing against the inferno
execute if predicate incendium:tick/20 if entity @s[tag=in.charm_standstill] if entity @p[distance=..10,gamemode=!spectator,predicate=incendium:location/altar_in_bounds] run function incendium:inferno/spawning/nether_star/entity_start_respawn


execute at @s run rotate @s ~10 ~
execute if predicate incendium:chance/15_percent run particle minecraft:ominous_spawning ~ ~ ~ .3 .3 .3 0.2 1 force @a[distance=..32]