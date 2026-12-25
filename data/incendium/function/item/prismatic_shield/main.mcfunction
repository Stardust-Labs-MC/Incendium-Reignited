

# slowly increase prismatic score used to generate prismatica swords
execute unless score @s in.prismatic matches 26.. run scoreboard players add @s in.prismatic 1

function incendium:item/prismatic_shield/summon_check


execute if entity @s[predicate=incendium:holding/dawnlight_spear,predicate=incendium:tick/60] unless score @s in.prismatic matches 26.. run scoreboard players add @s in.prismatic 1

function incendium:item/prismatic_shield/summon_check
