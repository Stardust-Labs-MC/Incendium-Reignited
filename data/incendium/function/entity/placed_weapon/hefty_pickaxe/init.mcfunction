#> from: incendium:entity/placed_weapon/init


execute if score %spawnitems_hefty_pickaxe in.config matches 1 run loot replace entity @s weapon.mainhand loot incendium:item/tool/hefty_pickaxe
tag @s add in.checked
