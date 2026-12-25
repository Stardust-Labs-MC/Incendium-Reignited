# @s: holy wrath marker

scoreboard players add @s in.lifetime 1

particle enchant ~ ~1.6 ~ 0 0 0 1 16 normal @a[distance=..128]
execute at @s if score @s in.lifetime matches ..35 run particle ominous_spawning ~ ~ ~ 0.1 0.1 0.1 50 16 normal @a[distance=..128]
execute at @s if score @s in.lifetime matches ..35 run particle portal ~ ~ ~ 0.1 0.1 0.1 5 16 normal @a[distance=..128]
execute positioned ~ ~-2 ~ align y as @a[distance=..3] run particle enchant ~ ~2 ~ 1 1 1 0.1 7 normal @a[distance=..128]
execute at @s positioned ~ ~-2 ~ align y run particle dust{color:[0.67,0.16,0.94],scale:2} ~ ~ ~ 1.7 0 1.7 0 22 normal @a[distance=..128]
execute at @s positioned ~ ~-2 ~ align y run particle dust{color:[0.60,0.16,0.94],scale:2} ~ ~ ~ 1.7 0 1.7 0 22 normal @a[distance=..128]

execute at @s if score @s in.lifetime matches 1 run playsound minecraft:block.trial_spawner.about_to_spawn_item player @a[distance=..15] ~ ~ ~ 1 0.5
execute at @s if score @s in.lifetime matches 37 run playsound block.trial_spawner.ambient_ominous player @a[distance=..15] ~ ~ ~ 2 1.5
execute at @s if score @s in.lifetime matches ..39 run tp @s ^ ^ ^ ~25 ~

execute at @s if score @s in.lifetime matches 39 run function incendium:item/scroll_of_returning/break_away


execute at @s if score @s in.lifetime matches 60 positioned ~ ~-2 ~ align y as @e[type=#incendium:scroll_targets,distance=..3,] run function incendium:item/scroll_of_returning/tp with entity @n[type=item_display,tag=in.warp_space,distance=..10] data




execute at @s if score @s in.lifetime matches ..61 run schedule function incendium:item/scroll_of_returning/warp_space/loop 2t

execute at @s if score @s in.lifetime matches 60.. run kill @s




