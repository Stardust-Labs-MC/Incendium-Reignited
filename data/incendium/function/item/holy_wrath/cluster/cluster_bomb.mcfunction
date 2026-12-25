# from ./bomb
# @s: arrows from cluster

# run until lifetime reaches 0 then explode
tag @s[tag=!in.checked] add in.checked
scoreboard players remove @s in.lifetime 1
execute if entity @s[scores={in.lifetime=..0}] run function incendium:item/holy_wrath/cluster/explode with entity @s data

# visuals
particle end_rod ~ ~ ~ 0 0 0 0 2 normal @a[distance=..128]

# loop until the attack ends
execute at @s run schedule function incendium:item/holy_wrath/cluster/loop 3t append