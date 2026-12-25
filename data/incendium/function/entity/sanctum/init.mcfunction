# @s: entity

data remove entity @s equipment.feet
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.0,mainhand:0.0,offhand:0.0,body:0.0,}

# set home pos
scoreboard players set @s in.radius_home 20
function incendium:entity/home_pos/get_home

team join in.sanctum @s
tag @s add in.checked
data modify entity @s CanJoinRaid set value false
data modify entity @s PatrolLeader set value false

# Ravager
execute if entity @s[type=ravager,tag=in.sanctum_ravager] run data merge entity @s {CustomName:{translate:"incendium.mob.sanctum.ravager.name",fallback:"Sanctum Ravager"},Team:in.sanctum}

# Apostle
execute if entity @s[type=pillager,tag=in.sanctum_apostle] run data merge entity @s {Team:in.sanctum,CustomName:{translate:"incendium.mob.sanctum.apostle.name",fallback:"Sanctum Apostle"},equipment:{mainhand:{id:"crossbow",count:1}}}

# Cultist
execute if entity @s[type=pillager,tag=in.sanctum_cultist] run data merge entity @s {Team:in.sanctum,CustomName:{translate:"incendium.mob.sanctum.cultist.name",fallback:"Sanctum Cultist"},equipment:{mainhand:{id:"crossbow",count:1}}}

# Inquisitor
execute if entity @s[type=vindicator,tag=in.sanctum_inquisitor] run data merge entity @s {CustomName:{translate:"incendium.mob.sanctum.inquisitor.name",fallback:"Sanctum Inquisitor"},equipment:{mainhand:{id:"iron_axe",count:1}}}

# Protector
execute if entity @s[type=vindicator,tag=in.sanctum_protector] run function incendium:entity/sanctum/protector/protector_init

# Evoker
execute if entity @s[type=evoker,tag=in.sanctum_ritualist] run data merge entity @s {CustomName:{translate:"incendium.mob.sanctum.ritualist.name",fallback:"Sanctum Ritualist"}}

# Illusioner
execute if entity @s[type=illusioner,tag=in.sanctum_illusionist] run function incendium:entity/sanctum/illusionist/illusionist_init
execute if entity @s[type=illusioner,tag=in.sanctum_illusionist_ragnarok] run function incendium:entity/sanctum/illusionist/illusionist_ragnarok_init

# Guardian
execute if entity @s[type=pillager,tag=in.sanctum_guardian] run function incendium:entity/sanctum/guardian/guardian_init

# Wither Loner
execute if entity @s[type=wither_skeleton,tag=in.wither_loner] run data merge entity @s {CustomName:{translate:"incendium.mob.sanctum.wither_loner.name",fallback:"Wither Loner"},equipment:{mainhand:{},offhand:{}},drop_chances:{mainhand:40.0f,offhand:40.0f}}
execute if entity @s[type=wither_skeleton,tag=in.wither_loner] run loot replace entity @s weapon.mainhand loot incendium:sanctum/loner_book
execute if entity @s[type=wither_skeleton,tag=in.wither_loner] run team leave @s
execute if entity @s[type=wither_skeleton,tag=in.wither_loner] run team join in.noname

# Sewer Ghast
execute if entity @s[type=ghast,tag=in.sewer_ghast] run data merge entity @s {CustomName:{translate:"incendium.mob.sanctum.sewer_ghast.name",fallback:"Sewer Ghast"}}
execute if entity @s[type=ghast,tag=in.sewer_ghast] run attribute @s scale base set 0.5
execute if entity @s[type=ghast,tag=in.sewer_ghast] run data modify entity @s ExplosionPower set value 0
execute if entity @s[type=ghast,tag=in.sewer_ghast] run team leave @s
execute if entity @s[type=ghast,tag=in.sewer_ghast] run team join in.noname