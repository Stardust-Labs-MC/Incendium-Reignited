# from: ./main
# @s: player wearing helm who health updated

## Speed Stuff
# does a bit of math to get a good speed value
# grab max health (x10000)
execute store result storage incendium:temp temp.speed float 1 run attribute @s minecraft:max_health get 10000

# grab health (x1000)
execute as @s[type=player] store result storage incendium:temp temp.health float 1000 run scoreboard players get @s in.health
execute as @s[type=!player] store result storage incendium:temp temp.health float 1000 run data get entity @s Health

execute store result score $speed in.dummy run compute default float incendium:scouts_helm_speed
# replace helm ;)
item modify entity @s armor.head incendium:scouts_battle_helm/update
stopsound @a[distance=..10] * minecraft:item.armor.equip_netherite
