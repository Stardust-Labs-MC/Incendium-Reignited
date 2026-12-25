#> from: incendium:entity/castle/alchemist/a_main

#when near other castle piglins, initiates heal phase

scoreboard players add @s in.mob_tick 1 
execute if score @s in.mob_tick matches 1 run tag @s add in.heal_spell

# starting animation to begin the heal spell
execute if score @s in.mob_tick matches 0..30 run function incendium:entity/castle/alchemist/heal/intro


# effects and particles for the regen spell
execute if predicate incendium:tick/5 if score @s in.mob_tick matches 30.. run function incendium:entity/castle/alchemist/heal/effects


execute if score @s[tag=in.has_target] in.mob_tick matches 100.. at @s run scoreboard players set @s in.mob_tick 40
execute if score @s[tag=!in.has_target] in.mob_tick matches 140.. at @s run function incendium:entity/castle/alchemist/heal/end

