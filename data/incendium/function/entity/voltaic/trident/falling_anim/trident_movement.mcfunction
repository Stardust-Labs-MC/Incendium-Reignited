




execute if score @s in.idle matches 400.. as @e[tag=in.pylon_trident,distance=..5] at @s run tp @s ~ ~-.35 ~




execute unless block ~ ~-.3 ~ #incendium:air run function incendium:entity/voltaic/trident/falling_anim/trident_land
execute if score @s in.idle matches 1000.. run function incendium:entity/voltaic/trident/falling_anim/trident_land

particle wax_off ~ ~.5 ~ 0 0 0 20 1 normal @a[distance=..128]



