


data modify entity @s data.player_check1 set from entity @s attack.player[0]
data modify entity @s data.player_check2 set from entity @s attack.player[1]
data modify entity @s data.player_check3 set from entity @s attack.player[2]
data modify entity @s data.player_check4 set from entity @s attack.player[3]
data remove entity @s attack

function incendium:item/voltaic_trident/break_check_player with entity @s data