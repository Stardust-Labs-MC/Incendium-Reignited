
scoreboard players add $raycast_run in.storage 1



execute positioned ^ ^ ^8 rotated ~ ~144 run function incendium:inferno/boss/shulker/star/line

#new line
execute positioned ^ ^ ^8 rotated ~ ~144 unless score $raycast_run in.storage matches 10.. run function incendium:inferno/boss/shulker/star/raycast

execute if score $raycast_run in.storage matches 10.. run scoreboard players set $raycast_run in.storage 0
