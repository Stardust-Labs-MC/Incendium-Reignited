tag @s add in.echo

scoreboard players add @s in.souls 50

# sonic attack, length scales with soul fuel
particle minecraft:sonic_boom ^ ^ ^ 0.2 0.2 0.2 0 10 normal @a[distance=..128]
particle minecraft:soul ^ ^ ^ 0.2 0.2 0.2 .05 5 normal @a[distance=..128]
execute positioned ^ ^ ^ as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,tag=!in.echo,distance=..2.5] run tag @s add in.echo_hit
execute positioned ^ ^ ^ as @n[type=!#incendium:other,predicate=!incendium:player/creative_spectator,tag=!in.echo,dx=0] run tag @s add in.echo_hit

execute if score @s in.souls matches ..900 positioned ^ ^ ^1.5 run return run function incendium:item/spites_echo/attack

execute at @s as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,tag=in.echo_hit] run function incendium:item/spites_echo/attack_hit


# close damage
execute at @s as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,tag=!in.echo,distance=..5] run function incendium:item/spites_echo/attack_close_hit

# visuals and sfx
execute at @s run function incendium:item/spites_echo/attack_visuals


# slowness drawback
effect give @s minecraft:slowness 7 2

# reset horn
execute if predicate incendium:holding/spites_echo/mainhand run item modify entity @s weapon.mainhand incendium:reset_spites_echo
execute unless predicate incendium:holding/spites_echo/mainhand if predicate incendium:holding/spites_echo/offhand run item modify entity @s weapon.offhand incendium:reset_spites_echo


tag @s remove in.echo
