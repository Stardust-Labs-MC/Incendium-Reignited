
# remove gold from hand
data remove entity @s equipment.offhand
scoreboard players set @s in.idle 0

# we accept the peace offering
scoreboard players reset @s in.timer
execute if entity @s[tag=in.angry] run function incendium:entity/villagers/calm_villager


# summon the barter loot based on profession
execute if entity @s[tag=in.village_brewer] run loot spawn ^ ^1 ^ loot incendium:cvill/warren_barter/brewer

execute if entity @s[tag=in.village_guard] run loot spawn ^ ^1 ^ loot incendium:cvill/warren_barter/guard

execute if entity @s[tag=in.village_lumberjack] run loot spawn ^ ^1 ^ loot incendium:cvill/warren_barter/lumberjack

execute if entity @s[tag=in.village_miner] run loot spawn ^ ^1 ^ loot incendium:cvill/warren_barter/miner

execute if entity @s[tag=in.piglin_civilian] run loot spawn ^ ^1 ^ loot incendium:cvill/warren_barter/civilain

# throw the loot at the nearest living player
execute at @s positioned ^ ^1.3 ^ as @e[distance=..1.3,type=item] run function incendium:entity/villagers/throw_barter
