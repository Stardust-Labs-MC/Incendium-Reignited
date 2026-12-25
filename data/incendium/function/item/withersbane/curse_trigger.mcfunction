

# randomly smite cursed targets
execute store result score @s in.random run random value 1..100
execute if score @s in.random matches 1..50 run function incendium:item/withersbane/curse_trigger_effects
# random chance to lose the curse status
execute if score @s in.random matches 91..100 run tag @s remove in.withersbane_curse
scoreboard players reset @s in.random