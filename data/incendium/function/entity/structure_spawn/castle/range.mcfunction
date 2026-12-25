
execute if entity @s[tag=in.spawn_range64] unless entity @p[distance=..64,gamemode=!spectator] run return fail
execute if entity @s[tag=!in.spawn_range64] unless entity @p[distance=..32,gamemode=!spectator] run return fail


# if castle spawning is on
execute if score %castle_spawn in.config matches 1 if entity @s if entity @p[distance=..128,gamemode=!spectator] run function incendium:entity/structure_spawn/castle/spawn

# if castle spawning is on but replaces with vanilla piglins
execute if score %castle_spawn in.config matches 0 if entity @s if entity @p[distance=..128,gamemode=!spectator] run function incendium:entity/structure_spawn/castle/spawn_no_custom



