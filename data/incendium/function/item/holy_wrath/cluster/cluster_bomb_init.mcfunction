

# set random offset data for when the cluster marker is summoned, it will have random location nearby and random lifetimes before exploding
execute store result storage incendium:temp temp.time double 1 run random value 5..11
execute store result storage incendium:temp temp.x double 0.25 run random value -11..11
execute store result storage incendium:temp temp.y double 0.25 run random value -1..6
execute store result storage incendium:temp temp.z double 0.25 run random value -11..11
# store arrow data to transfer to each cluster bomb
data modify storage incendium:temp temp.data set from entity @s data

# summon the cluster marker using storage incendium:temp
function incendium:item/holy_wrath/cluster/cluster_bomb_summon with storage incendium:temp temp

# start the cluster bomb loop on the marker
execute as @n[type=marker,tag=in.cluster_bomb,tag=!in.checked,distance=..5] run function incendium:item/holy_wrath/cluster/cluster_bomb