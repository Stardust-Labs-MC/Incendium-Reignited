

# holding visuals
particle minecraft:end_rod ~ ~ ~ 25 25 25 0.1 60 normal @a[distance=..128]
particle minecraft:wax_off ~ ~ ~ 25 25 25 0.1 20 normal @a[distance=..128]

tag @s add in.self

# gives slowness to nearby targets without the curse
execute as @e[type=#incendium:withersbane_targets,tag=!in.withersbane_curse,distance=..25] run effect give @s slowness 10 1 true

# trigger the curse effects on nearby targets with the curse
execute as @e[type=#incendium:withersbane_targets,tag=in.withersbane_curse,distance=..25] at @s run function incendium:item/withersbane/curse_trigger


# prismatica synergy: randomly trigger the prismatica swords on nearby targets with the curse
execute if score @s in.prismatic matches 5.. if predicate incendium:chance/33_percent as @n[type=#incendium:withersbane_targets,distance=..25,tag=in.withersbane_curse] run function incendium:item/withersbane/prismatica_trigger
execute if score @s in.prismatic matches 5.. if predicate incendium:chance/5_percent as @n[type=#incendium:withersbane_targets,distance=..25] run function incendium:item/withersbane/prismatica_trigger

tag @s remove in.self
