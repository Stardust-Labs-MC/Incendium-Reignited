#particle effect{color:[0.000,0.969,1.000]} ~ ~ ~ 0 0 0 .5 1 force @a[distance=..64]

execute if predicate incendium:chance/75_percent run particle minecraft:trial_spawner_detection_ominous ~ ~ ~ 0 0 0 .05 1 force @a[distance=..32]
schedule function incendium:inferno/boss/death_animation/key_particle_loop 1t