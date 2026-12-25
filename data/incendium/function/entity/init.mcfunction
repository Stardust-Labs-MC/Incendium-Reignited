#> from: incendium:clean_up_7s, incendium:admin/summon/misc/ghast_sentry, incendium:admin/summon/misc/warrior, incendium:admin/summon/misc/toxic_slime, incendium:admin/summon/misc/torte, incendium:admin/summon/misc/spirit, incendium:admin/summon/misc/skeli_bro, incendium:admin/summon/misc/scientist
execute store result score @s in.random run random value 1..2

item modify entity @s incendium:init_clock incendium:remove_all

item modify entity @s incendium:init_enchant_item incendium:remove_enchants


data modify entity @s PersistenceRequired set value true
data modify entity @s CanPickUpLoot set value false
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.0,mainhand:0.0,offhand:0.0,body:0.0}


# castle
execute if entity @s[tag=!in.checked,tag=in.castle] run function incendium:entity/castle/init

# placed weapons
execute if entity @s[tag=in.placed_weapon] run function incendium:entity/placed_weapon/init

# sanctum
execute if score %sanctum_spawn in.config matches 1 if entity @s[tag=!in.checked,tag=in.sanctum] run function incendium:entity/sanctum/init

# piglin village
execute if score %piglin_village_spawn in.config matches 1 if entity @s[type=piglin,tag=!in.checked,tag=in.village_piglin] run function incendium:entity/villagers/init/init


# spirit
execute if score %spirit_spawn in.config matches 1 if entity @s[type=vex,tag=in.spirit,tag=!in.checked] run function incendium:entity/spirit/init

# kitchen
execute if score %kitchen_spawn in.config matches 1 if entity @s[type=skeleton,tag=!in.checked,tag=in.torte] run function incendium:entity/quartz_kitchen/torte_init
execute if score %kitchen_spawn in.config matches 1 if entity @s[type=skeleton,tag=!in.checked,tag=in.skele_bro] run function incendium:entity/quartz_kitchen/skele_bro

# withered and ruined lab
execute if score %withered_spawn in.config matches 1 if entity @s[type=#minecraft:skeletons,tag=!in.checked,tag=in.ruined_lab] run function incendium:entity/ruined_lab/init

# toxic slime
execute if entity @s[type=slime,tag=in.toxic_slime,tag=in.toxic_slime_small,tag=!in.checked] run function incendium:entity/toxic_heap/toxic_slime/small/init
execute if entity @s[type=slime,tag=in.toxic_slime,tag=in.toxic_slime_medium,tag=!in.checked] run function incendium:entity/toxic_heap/toxic_slime/medium/init
execute if entity @s[type=slime,tag=in.toxic_slime,tag=in.toxic_slime_large,tag=!in.checked] run function incendium:entity/toxic_heap/toxic_slime/large/init

# reactor
execute if score %reactor_spawn in.config matches 1 if entity @s[type=ghast,tag=in.ghast_sentry,tag=!in.checked] run function incendium:entity/ghast_sentry/init
execute if score %reactor_spawn in.config matches 1 if entity @s[type=wither_skeleton,tag=in.director,tag=!in.checked] run function incendium:entity/reactor/director
execute if score %reactor_spawn in.config matches 1 if entity @s[type=bogged,tag=in.reactor_worker,tag=!in.checked] run function incendium:entity/reactor/reactor_worker

# dune blaze
execute if score %dune_blaze_spawn in.config matches 1 if entity @s[type=blaze,tag=in.dune_blaze,tag=!in.checked] run function incendium:entity/dune_blaze/init

# pyre ghastling
execute if score %pyre_ghastling_spawn in.config matches 1 if entity @s[type=#incendium:happy_ghast,tag=in.pyre_ghastling,tag=!in.checked] run function incendium:entity/pyre_ghastling/init

# voltaic pylon
execute if score %voltaic_pylon_spawn in.config matches 1 if entity @s[type=skeleton,tag=in.voltaic_guard,tag=!in.checked] run function incendium:entity/voltaic/guard
execute if score %voltaic_pylon_spawn in.config matches 1 if entity @s[type=skeleton,tag=in.voltaic_ranger,tag=!in.checked] run function incendium:entity/voltaic/ranger
execute if score %voltaic_pylon_spawn in.config matches 1 if entity @s[type=breeze,tag=in.voltaic_breeze,tag=!in.checked] run function incendium:entity/voltaic/breeze
execute if entity @s[type=armor_stand,tag=in.voltaic_wind,tag=!in.checked] run function incendium:entity/voltaic/air_vent/summon

# pipeline sentry
execute if score %pipeline_spawn in.config matches 1 if entity @s[type=blaze,tag=in.sentry,tag=!in.checked] run function incendium:entity/pipeline/sentry/init

tag @s add in.checked
scoreboard players reset @s in.random