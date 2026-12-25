
execute store result storage incendium:temp temp.x double 0.1 run random value 1..14
execute store result storage incendium:temp temp.y double 0.1 run random value 1..110
execute store result storage incendium:temp temp.z double 0.1 run random value 1..14
function incendium:entity/voltaic/air_vent/particle_air with storage incendium:temp temp

execute if predicate incendium:chance/2_percent positioned ~ ~7 ~ run playsound minecraft:entity.breeze.inhale block @a[distance=..64] ~ ~ ~ .5 .6

execute if predicate incendium:chance/2_percent positioned ~ ~8 ~ run playsound minecraft:entity.breeze.slide block @a[distance=..64] ~ ~ ~ .8 .5


execute positioned ~-1.4 ~-1 ~-1.4 run effect give @e[type=!#incendium:other,distance=..33,dx=2,dy=20,dz=2] levitation 1 1 true


