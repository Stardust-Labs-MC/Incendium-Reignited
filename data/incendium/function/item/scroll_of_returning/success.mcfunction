# from: item/scroll_of_returning/use
# @s: player

# Fancy pre-tp particles
execute at @s run particle minecraft:large_smoke ~ ~ ~ 0 0 0 0.1 50
execute at @s run particle minecraft:dust_color_transition{from_color:[0.5f,0.2f,0.66f], scale:4.0, to_color:[1.0f,0.5f,0.0f]} ~ ~ ~ 0.25 0.5 0.25 0.35 25


function incendium:item/scroll_of_returning/summon



