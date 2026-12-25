# from: item/scroll_of_returning/use
# @s: player

# Lucky, it saves you
execute if score @s in.random matches 1 run playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 1 1.4
execute if score @s in.random matches 1 unless slots entity @s incendium:has_empty_space at @s run loot spawn ~ ~1 ~ loot incendium:item/tool/scroll_of_returning
execute if score @s in.random matches 1 if slots entity @s incendium:has_empty_space run loot give @s loot incendium:item/tool/scroll_of_returning

# Nope, it's gone
execute if score @s in.random matches 2.. run playsound minecraft:block.respawn_anchor.deplete master @s ~ ~ ~ 1 0.8

# Particle no matter what
particle minecraft:large_smoke ~ ~1 ~ 0.5 0.5 0.5 0.1 20 normal @a[distance=..128]