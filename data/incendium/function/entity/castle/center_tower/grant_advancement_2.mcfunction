
# did the player kill at least 1 piglin in this castle?
$execute unless data entity @n[type=marker,distance=..1,tag=in.castle_center] data{participants:[{UUID:$(castle_player_uuid)}]} run return fail

advancement grant @s only incendium:ash_barrens/castle/conqueror

tag @n[type=marker,distance=..1,tag=in.castle_center] add in.castle_center_conquered
