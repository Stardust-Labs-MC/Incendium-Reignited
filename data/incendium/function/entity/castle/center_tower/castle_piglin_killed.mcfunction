# logs the players that obtained a kill at this castle
$execute unless data entity @s data{participants:[{UUID:$(castle_player_uuid)}]} run data modify entity @s data.participants append value {UUID:$(castle_player_uuid)}

schedule function incendium:entity/castle/center_tower/10t_suspense_delay 10t