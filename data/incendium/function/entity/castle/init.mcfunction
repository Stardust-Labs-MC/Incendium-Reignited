# @s: entity

team join in.castle @s
tag @s add in.checked

data modify entity @s PersistenceRequired set value true
data modify entity @s IsImmuneToZombification set value true
data modify entity @s CanPickUpLoot set value false

attribute @s follow_range base set 20

# set home pos
execute as @s[tag=!in.paratrooper] run scoreboard players set @s in.radius_home 20
execute as @s[tag=in.paratrooper] run scoreboard players set @s in.radius_home 64
function incendium:entity/home_pos/get_home

execute if entity @s[type=piglin] run data modify entity @s CannotHunt set value true
execute if entity @s[tag=in.archer] run function incendium:entity/castle/archer/init
execute if entity @s[tag=in.pyro] run function incendium:entity/castle/pyro/init
execute if entity @s[tag=in.alchemist] run function incendium:entity/castle/alchemist/init
execute if entity @s[tag=in.blacksmith] run function incendium:entity/castle/blacksmith/init
execute if entity @s[tag=in.knight,tag=!in.knight_captain] run function incendium:entity/castle/knight/init
execute if entity @s[tag=in.knight_captain] run function incendium:entity/castle/knight_captain/init
execute if entity @s[tag=in.paratrooper] run function incendium:entity/castle/paratrooper/init
execute if entity @s[tag=in.scout] run function incendium:entity/castle/scout/init



########

# vanilla refresh combat
tag @s add refresh_piglin_trimchecked


