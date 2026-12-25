scoreboard players add @s in.mob_tick2 1

# splash potion throw prep and cooldown

execute if score @s in.mob_tick2 matches 311 run function incendium:entity/castle/alchemist/potion/throw_potion
execute if score @s in.mob_tick2 matches 312 run data remove entity @s equipment.mainhand
execute if score @s in.mob_tick2 matches 350 if predicate incendium:chance/25_percent run scoreboard players set @s in.mob_tick2 300

#end
execute if score @s in.mob_tick2 matches 350 run function incendium:entity/castle/alchemist/potion/end
execute if score @s in.mob_tick2 matches 300.. if entity @s[tag=!in.has_target] run function incendium:entity/castle/alchemist/potion/end
