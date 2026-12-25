

data modify entity @s data.shulker_owner set from entity @s UUID
data modify entity @s data.shulker_target set from entity @s UUID



data modify entity @s data.shulker_target set from entity @r[distance=..32,predicate=!incendium:player/creative_spectator] UUID

function incendium:inferno/boss/shulker/summon_2 with entity @s data