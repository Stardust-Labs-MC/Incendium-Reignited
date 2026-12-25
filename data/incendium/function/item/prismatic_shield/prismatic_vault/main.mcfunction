
# reate random glowing visuals on the sword
execute unless score @s in.idle matches 1.. store result score @s in.idle run random value 99999..9999999
scoreboard players add @s in.idle 1
execute store result entity @s data.Glowing int 2 run scoreboard players get @s in.idle
function incendium:item/prismatic_shield/prismatic_vault/glowing_change with entity @s data


# when in attack mode
function incendium:item/prismatic_shield/prismatic_vault/attacking with entity @s data.pos



# reset stuff and loop
scoreboard players reset @s[scores={in.idle=9999999..}] in.idle
execute unless data entity @s data run kill @s
schedule function incendium:item/prismatic_shield/prismatic_vault/loop 1t replace