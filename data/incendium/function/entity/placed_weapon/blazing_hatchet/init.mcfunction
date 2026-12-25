#> from: incendium:entity/placed_weapon/init


execute if score %spawnitems_blazing_hatchet in.config matches 1 run loot replace entity @s weapon.mainhand loot incendium:item/weapon/blazing_hatchet
tag @s add in.checked
