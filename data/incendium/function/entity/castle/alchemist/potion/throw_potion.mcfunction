
# identfies a target

execute on target run tag @s[distance=..16] add in.target_spotted

function incendium:entity/castle/alchemist/potion/target_identify

function incendium:entity/castle/alchemist/action/equip_potion

execute if entity @n[tag=in.valid_target,distance=..6.5] run tag @s add in.target_close

# prepare motion for potion based on target distance and grabbing target before setting motion

execute if entity @s[tag=!in.target_close] facing entity @n[tag=in.valid_target] eyes positioned 0.0 0.0 0.0 run tp ^ ^.1 ^.8
execute if entity @s[tag=in.target_close] facing entity @n[tag=in.valid_target] feet positioned 0.0 0.0 0.0 run tp ^ ^.05 ^.35
data modify storage incendium:temp temp.Motion set from entity @s Pos
data modify storage incendium:temp temp.Owner set from entity @s UUID
data modify storage incendium:temp temp.potion_contents set from entity @s equipment.mainhand.components."minecraft:potion_contents"
tp ~ ~ ~


function incendium:entity/castle/alchemist/potion/throw_potion_motion with storage incendium:temp temp


playsound entity.witch.throw hostile @a[distance=..32] ~ ~ ~ 1 1.1
playsound entity.splash_potion.throw hostile @a[distance=..32] ~ ~ ~ .5 .5

tag @e[type=!#incendium:other,tag=in.target_spotted,distance=..24] remove in.target_spotted
tag @e[type=!#incendium:other,tag=in.valid_target,distance=..24] remove in.valid_target

tag @s remove in.alone_target
tag @s remove in.undead_target
tag @s remove in.target_ally_close
tag @s remove in.target_ally_on_fire