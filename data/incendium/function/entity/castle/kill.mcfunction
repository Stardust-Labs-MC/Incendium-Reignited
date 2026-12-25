advancement revoke @s only incendium:technical/kill_castle_piglin
execute unless entity @p[distance=..10,advancements={incendium:technical/kill_castle_piglin=true}] run function incendium:entity/castle/kill_sound


# conqueror detection
# adds player to current castle conqueror completion
data modify storage incendium:temp castle_player_uuid set from entity @s UUID

execute as @n[type=marker,tag=in.castle_center,distance=..128] run function incendium:entity/castle/center_tower/castle_piglin_killed with storage incendium:temp