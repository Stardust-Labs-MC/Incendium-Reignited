
# audio visuals
particle end_rod ~ ~ ~ 0.0 0.0 0.0 0.75 30 normal @a[distance=..128]
playsound block.beacon.activate player @a[distance=..15] ~ ~ ~ 1.4 2
scoreboard players remove @s in.prismatic 5
function incendium:item/prismatic_shield/summon_check

execute store result storage incendium:temp temp.random_x int 0.2 run random value -10..10
execute store result storage incendium:temp temp.random_y int 0.2 run random value -4..0
execute store result storage incendium:temp temp.random_z int 0.1 run random value -6..6
data modify storage incendium:temp temp.rotate set from entity @s Rotation

# create dawnlight sword projectile facing the same as the user
function incendium:item/prismatic_shield/prismatic_vault/summon_projectile_macro with storage incendium:temp temp

# init the projectile
execute as @n[type=item_display,distance=..5,tag=!in.checked,tag=in.prismatic_item] run function incendium:item/prismatic_shield/prismatic_vault/attack_init

