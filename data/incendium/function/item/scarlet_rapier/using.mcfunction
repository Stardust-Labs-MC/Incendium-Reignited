
execute if score @s in.scarlet_rapier matches 10 run function incendium:item/scarlet_rapier/parry_failure
execute unless score @s in.scarlet_rapier matches 11.. run scoreboard players add @s in.scarlet_rapier 1
advancement revoke @s only incendium:technical/using/scarlet_rapier using