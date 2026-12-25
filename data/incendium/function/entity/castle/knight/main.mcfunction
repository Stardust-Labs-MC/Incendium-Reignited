#> from  ENCHANT incendium:technical/entity/knight
# @s: knight


execute unless predicate incendium:effect/weakness if predicate incendium:vehicle/has_vehicle run function incendium:entity/boat_slayer

# get current health
execute store result score @s in.mob_health run data get entity @s Health

# check for vaild players and get their y value
execute on target run tag @s[predicate=incendium:player/gamemode_living,distance=..25] add in.valid_player

### Check if I see a player
# normie ray
execute if entity @p[tag=in.valid_player,distance=..15] anchored eyes facing entity @p[tag=in.valid_player] eyes run function incendium:entity/castle/knight/ray/eyes/start

# feet ray
execute if entity @p[tag=in.valid_player,distance=..15] anchored feet positioned ~ ~0.2 ~ facing entity @p[tag=in.valid_player] feet run function incendium:entity/castle/knight/ray/feet/start

execute if entity @s[tag=!in.found_feet] store result score @s in.y run data get entity @s Pos[1]
execute if entity @s[tag=!in.found_feet] as @p[tag=in.valid_player,distance=..15] store result score @s in.y run data get entity @s Pos[1]


### Use items
# fire res
execute if entity @s[tag=in.fire_resistance,tag=in.choose_action] run function incendium:entity/castle/utils/use/fire_resistance

# milk
execute if entity @s[tag=in.milk,tag=in.choose_action] run function incendium:entity/castle/utils/use/milk

# gapple
execute if entity @s[tag=in.golden_apple,tag=in.choose_action] run function incendium:entity/castle/utils/use/golden_apple



### Equip some items dynamically

execute if score %knightgriefing in.config matches 1 if entity @p[tag=in.valid_player,distance=..6.5] if entity @s[predicate=incendium:entity/knight_target,tag=!in.pick,tag=!in.choose_action,predicate=!incendium:effect/weakness] run function incendium:entity/castle/knight/action/equip/pickaxe

execute if entity @s[tag=in.found_feet,tag=in.found_player,tag=!in.sword,tag=!in.choose_action] unless entity @p[tag=in.valid_player,distance=..8,predicate=incendium:player/using_shield] run function incendium:entity/castle/knight/action/equip/sword

execute if entity @p[tag=in.valid_player,distance=..6,predicate=incendium:player/using_shield] if entity @s[tag=in.found_player,tag=!in.axe,tag=!in.choose_action,predicate=incendium:chance/12_percent] run function incendium:entity/castle/knight/action/equip/axe


### Knight smash?
execute if score %knightgriefing in.config matches 1 unless predicate incendium:vehicle/has_vehicle if entity @s[tag=in.pick,tag=!in.found_player,predicate=!incendium:effect/weakness] anchored eyes facing entity @p[tag=in.valid_player,distance=..6.5] eyes run function incendium:entity/castle/knight/action/smash/start

execute if score %knightgriefing in.config matches 1 unless predicate incendium:vehicle/has_vehicle if entity @s[tag=in.pick,tag=!in.found_feet,tag=in.found_player,predicate=!incendium:effect/weakness] if score @s in.y <= @p[tag=in.valid_player, distance=..6.5] in.y anchored feet positioned ~ ~0.2 ~ facing entity @p[tag=in.valid_player,distance=..6.5] feet run function incendium:entity/castle/knight/action/smash/start

tag @s remove in.found_player
tag @s remove in.found_feet
tag @s remove in.choose_action

scoreboard players reset @p[tag=in.valid_player,distance=..26] in.y
scoreboard players reset @s in.y
scoreboard players reset @s in.random
tag @p[tag=in.valid_player,distance=..26] remove in.valid_player

