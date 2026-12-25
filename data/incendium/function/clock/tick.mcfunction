

# from: function/load (and self)
# @s: server


scoreboard players add %gametime in.gametime 1
execute if data storage incendium:temp temp run data remove storage incendium:temp temp


execute as @a[scores={in.admin_trigger=-2147483648..}] at @s run function incendium:admin/trigger/trigger

# cd counters
scoreboard players remove @a[scores={in.spell_cd=1..}] in.spell_cd 1
scoreboard players remove @a[scores={in.item_cd=1..}] in.item_cd 1
scoreboard players remove @a[scores={in.shield_cd=1..}] in.shield_cd 1
scoreboard players remove @a[scores={in.melee_cd=1..}] in.melee_cd 1
scoreboard players remove @a[scores={in.db_combo=1..}] in.db_combo 1
scoreboard players reset @a[scores={in.prismatic=0..},predicate=!incendium:holding/prismatic] in.prismatic

# trailblazer dectection to see if a player is currently using a trailblazer
scoreboard players reset @a[advancements={incendium:technical/using/trailblazer=false},scores={in.trailblazer=1..}] in.trailblazer
execute as @a[advancements={incendium:technical/using/trailblazer=true}] at @s run function incendium:item/trailblazer/using

# ragnarok dectection to see if a player is currently using a ragnarok
scoreboard players reset @a[advancements={incendium:technical/using/ragnarok=false},scores={in.ragnarok=1..}] in.ragnarok
execute as @a[advancements={incendium:technical/using/ragnarok=true}] at @s run function incendium:item/ragnarok/using

# shield dectection to see if a player is currently using a shield
scoreboard players reset @a[advancements={incendium:technical/using/shield=false},scores={in.shielding=1..}] in.shielding
execute as @a[advancements={incendium:technical/using/shield=true}] run function incendium:player/event/shielding

# scarlet rapier dectection to see if a player is currently using scarlet rapier
scoreboard players reset @a[advancements={incendium:technical/using/scarlet_rapier=false},scores={in.scarlet_rapier=1..}] in.scarlet_rapier
execute as @a[advancements={incendium:technical/using/scarlet_rapier=true}] at @s run function incendium:item/scarlet_rapier/using



execute in the_nether as @e[tag=in.pylon_trident_interaction,type=interaction] at @s if entity @p[distance=..128] run function incendium:entity/voltaic/trident/main


#===========================

## HOVERING INFERNO

execute as @e[tag=in.hovering_inferno,type=blaze] at @s run function incendium:inferno/boss/a_main with entity @s data
execute as @e[type=#incendium:inferno_entity,tag=in.inferno_entity] at @s run function incendium:inferno/boss/inferno_entity

# nether star entity
execute in the_nether as @e[tag=in.charm,type=item_display] at @s run function incendium:inferno/spawning/nether_star/entity

schedule function incendium:clock/tick 1t replace