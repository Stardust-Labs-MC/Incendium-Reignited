
# if holding gold then face nearest living player and countdown the idle timer
rotate @s facing entity @p[gamemode=!spectator,distance=..15]

scoreboard players add @s in.idle 1


# start barter after a while
execute if score @s in.idle matches 19.. unless predicate incendium:holding/warrens_crest run function incendium:entity/villagers/villager_barter

execute if score @s in.idle matches 19.. if predicate incendium:holding/warrens_crest run function incendium:entity/villagers/villager_warren_barter

