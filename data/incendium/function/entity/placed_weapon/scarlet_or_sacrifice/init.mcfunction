#> from: incendium:entity/placed_weapon/scarlet_or_sacrifice/init

# vampire_or_sacrifice
#   ^ thats from star! -
tag @s add in.checked

#both disabled
#execute if score %spawnitems_scarlet_rapier in.config matches 0 if score %spawnitems_greatsword_of_sacrifice in.config matches 0 run return run tp @s ~0.1 ~-.2 ~


#individual
execute if score %spawnitems_scarlet_rapier in.config matches 1 if score %spawnitems_greatsword_of_sacrifice in.config matches 0 run loot replace entity @s weapon.mainhand loot incendium:item/weapon/scarlet_rapier
execute if score %spawnitems_scarlet_rapier in.config matches 0 if score %spawnitems_greatsword_of_sacrifice in.config matches 1 run loot replace entity @s weapon.mainhand loot incendium:item/weapon/greatsword_of_sacrifice

#both enabled (default)
execute if score %spawnitems_scarlet_rapier in.config matches 1 if score %spawnitems_greatsword_of_sacrifice in.config matches 1 run loot replace entity @s weapon.mainhand loot incendium:item/scarlet_or_sacrifice


tp @s ^-0.4 ^-0.8 ^

