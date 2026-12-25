


data modify storage incendium:temp temp.unbreaking set value 0
$execute store result storage incendium:temp temp.unbreaking float 1 run data get entity @s equipment.$(slot).components."minecraft:enchantments"."minecraft:unbreaking"
data modify storage incendium:temp temp.damage set compute default float incendium:armor_dent
$item modify entity @s armor.$(slot) incendium:damage_10
