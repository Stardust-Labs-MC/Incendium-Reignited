

execute if score %spawnitems_sentrys_wrath in.config matches 1 run loot replace entity @s container.0 loot incendium:item/weapon/sentrys_wrath

data modify entity @s Age set value -32768
data modify entity @s NoGravity set value true
tag @s add in.checked