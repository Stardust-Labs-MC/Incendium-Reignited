
scoreboard players add #distance in.fire_laser 1

execute if score #distance in.fire_laser matches 100.. run return run function incendium:item/dawnlight_spear/ray/end
execute if score #distance in.fire_laser matches ..100 positioned ^ ^ ^0.2 unless block ~ ~ ~ #incendium:air run return run function incendium:item/dawnlight_spear/ray/end

execute if score #distance in.fire_laser matches ..100 positioned ^ ^ ^0.2 if block ~ ~ ~ #incendium:air run function incendium:item/dawnlight_spear/ray/iter