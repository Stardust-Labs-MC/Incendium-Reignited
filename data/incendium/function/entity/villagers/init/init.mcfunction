# @s: piglin villager
attribute @s follow_range base set 0
attribute @s attack_damage base set -100
attribute @s armor base set 0
attribute @s armor_toughness base set 0
data modify entity @s CannotHunt set value 1b
data modify entity @s IsImmuneToZombification set value true
scoreboard players set @s in.idle 0
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.0,mainhand:0.0,offhand:0.0,body:0.0,}

# set home pos
scoreboard players set @s in.radius_home 20
function incendium:entity/home_pos/get_home

team join in.village @s
execute if entity @s[tag=in.village_brewer] run function incendium:entity/villagers/init/brewer_init
execute if entity @s[tag=in.village_guard] run function incendium:entity/villagers/init/guard_init
execute if entity @s[tag=in.village_lumberjack] run function incendium:entity/villagers/init/lumberjack_init
execute if entity @s[tag=in.village_miner] run function incendium:entity/villagers/init/miner_init
execute if entity @s[tag=in.village_civilian] run function incendium:entity/villagers/init/civilian_init
