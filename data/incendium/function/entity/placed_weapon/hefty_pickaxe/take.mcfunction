advancement revoke @s only incendium:technical/take_placed_weapon/hefty_pickaxe

execute if score %spawnitems_hefty_pickaxe in.config matches 0 run return fail

function incendium:entity/placed_weapon/take


execute at @n[type=armor_stand,distance=..20,tag=in.placed_weapon] positioned ^-.5 ^ ^ positioned ~ ~1.5 ~ run particle minecraft:wax_off ~ ~ ~ .3 .3 .3 10 6

execute as @n[type=armor_stand,distance=..20,tag=in.placed_weapon_hefty_pickaxe] run tag @s remove in.placed_weapon_hefty_pickaxe
