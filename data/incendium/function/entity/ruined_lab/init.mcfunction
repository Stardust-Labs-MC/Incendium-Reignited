

data modify entity @s PersistenceRequired set value true
data modify entity @s CanPickUpLoot set value false

attribute @s follow_range base set 20

# set home pos
scoreboard players set @s in.radius_home 20
function incendium:entity/home_pos/get_home

execute as @s[tag=in.warrior] run function incendium:entity/withered/warrior
execute as @s[tag=in.withered_scientist] run function incendium:entity/ruined_lab/scientist
execute as @s[tag=in.withered_guard] run function incendium:entity/ruined_lab/guard
execute as @s[tag=in.withered_forger] run function incendium:entity/ruined_lab/forger
