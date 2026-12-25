advancement revoke @s only incendium:technical/take_placed_weapon/blazing_hatchet

execute if score %spawnitems_blazing_hatchet in.config matches 0 run return run kill @n[type=armor_stand,distance=..20,tag=in.placed_weapon_blazing_hatchet]

function incendium:entity/placed_weapon/take

execute at @n[type=armor_stand,distance=..20,tag=in.placed_weapon] positioned ~ ~1.5 ~ run particle minecraft:wax_off ~ ~ ~ .3 .3 .3 10 6

kill @n[type=armor_stand,distance=..20,tag=in.placed_weapon_blazing_hatchet]

