#> from: entity/init



data remove entity @s equipment.feet
tag @s add in.checked

execute if entity @s[tag=in.placed_weapon_multiplex] run function incendium:entity/placed_weapon/multiplex/init

execute if entity @s[tag=in.placed_weapon_blazing_hatchet] run function incendium:entity/placed_weapon/blazing_hatchet/init

execute if entity @s[tag=in.placed_weapon_daybreaker] run function incendium:entity/placed_weapon/daybreaker/init
execute if entity @s[tag=in.placed_weapon_hefty_pickaxe] run function incendium:entity/placed_weapon/hefty_pickaxe/init

execute if entity @s[tag=in.placed_weapon_sentrys_wrath] run function incendium:entity/placed_weapon/sentrys_wrath/init

execute if entity @s[tag=in.placed_weapon_scarlet_or_sacrifice] run function incendium:entity/placed_weapon/scarlet_or_sacrifice/init

execute if entity @s[tag=in.placed_weapon_voltaic_trident] run function incendium:entity/placed_weapon/voltaic_trident/init

execute if entity @s[tag=in.placed_weapon_dawnlight] run function incendium:entity/placed_weapon/dawnlight/init
