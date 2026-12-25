
# increase prismatic score which is used as a timer here
scoreboard players add @s in.prismatic 1

# if exsting for to long then perish
execute if score @s in.prismatic matches 100.. run return run kill @s

# change teleport_duration
execute if score @s in.prismatic matches 3 run data modify entity @s teleport_duration set value 1

# always face towards the target position
$execute if score @s in.prismatic matches 1.. run rotate @s facing $(x) $(y) $(z)

# after 1 second start moving towards the target position
execute if score @s in.prismatic matches 15.. run tp ^ ^ ^0.7

# audio visuals
function incendium:item/prismatic_shield/prismatic_vault/attacking_visuals

# if close to target position or entity in the way then boom
$execute if score @s in.prismatic matches 15.. positioned $(x) $(y) $(z) if entity @n[tag=in.attacking,tag=in.prismatic_item,distance=..0.8,type=item_display] run function incendium:item/prismatic_shield/prismatic_vault/hit
execute if score @s in.prismatic matches 15.. run function incendium:item/prismatic_shield/prismatic_vault/attack_entity with entity @s data


# at 1 second rotate sword
execute if score @s[tag=in.prismatic_sword] in.prismatic matches 15 run data modify entity @s transformation.right_rotation set value [0.415f,1f,0.415f,1f]

