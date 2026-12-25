# use attack with range based on the exp inside the horn and give a slowness drawback give darkness to a target player for a few seconds

# data get the durability of the horn
execute unless predicate incendium:holding/spites_echo/mainhand if predicate incendium:holding/spites_echo/offhand store result score @s in.souls run data get entity @s equipment.offhand.components.minecraft:damage
execute if predicate incendium:holding/spites_echo/mainhand store result score @s in.souls run data get entity @s SelectedItem.components.minecraft:damage


# horn use visual
execute if predicate incendium:tick/10 run particle minecraft:shriek{delay:22} ^ ^1.8 ^1 0 0 0 0.1 1 normal @a[distance=..128]

execute if score @s in.souls matches ..500 positioned ^ ^1.5 ^2 run function incendium:item/spites_echo/attack



# reset advancement
advancement revoke @s only incendium:technical/use_spites_echo

scoreboard players reset @s in.souls