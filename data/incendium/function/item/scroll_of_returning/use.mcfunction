# from: advancement/technical/use_scroll_of_returning
# @s: player

execute store result score @s in.random run random value 1..6

execute if dimension minecraft:the_nether run function incendium:item/scroll_of_returning/success
execute unless dimension minecraft:the_nether run function incendium:item/scroll_of_returning/fail

scoreboard players reset @s in.random

advancement revoke @s only incendium:technical/use_scroll_of_returning