# @s: pyre ghastling

execute if entity @s[tag=in.baby] if predicate incendium:chance/10_percent unless predicate incendium:is/age_locked run scoreboard players remove @s[scores={in.spell=1..}] in.spell 1
execute if entity @s[tag=in.baby] if score @s in.spell matches ..0 run function incendium:entity/pyre_ghastling/grow
execute if entity @s[tag=in.baby] if score @s in.spell matches ..399 if predicate incendium:is/age_locked run scoreboard players set @s in.spell 400
# visuals
execute as @s[tag=!in.soul_flame,tag=!in.copper_flame,tag=!in.baby] run particle minecraft:flame ~ ~ ~ 1.6 1.6 1.6 0 4 normal @a[distance=..128]
execute as @s[tag=in.soul_flame,tag=!in.copper_flame,tag=!in.baby] run particle minecraft:soul_fire_flame ~ ~ ~ 1.6 1.6 1.6 0 4 normal @a[distance=..128]
execute as @s[tag=!in.soul_flame,tag=in.copper_flame,tag=!in.baby] run particle minecraft:copper_fire_flame ~ ~ ~ 1.6 1.6 1.6 0 4 normal @a[distance=..128]

execute as @s[tag=!in.soul_flame,tag=!in.copper_flame,tag=in.baby] run particle minecraft:flame ~ ~ ~ 0.75 0.75 0.75 0 1 normal @a[distance=..128]
execute as @s[tag=in.soul_flame,tag=!in.copper_flame,tag=in.baby] run particle minecraft:soul_fire_flame ~ ~ ~ 0.75 0.75 0.75 0 1 normal @a[distance=..128]
execute as @s[tag=!in.soul_flame,tag=in.copper_flame,tag=in.baby] run particle minecraft:copper_fire_flame ~ ~ ~ 0.75 0.75 0.75 0 1 normal @a[distance=..128]



# 1 person ride plz
execute on passengers on vehicle run scoreboard players add @s in.storage 1
execute if score @s in.storage matches 2.. run function incendium:entity/pyre_ghastling/kick_off
execute if score @s in.storage matches 1 on passengers run data modify entity @n[tag=in.pyre_ghastling,distance=..5,scores={in.storage=1},type=happy_ghast] data.owner set from entity @s UUID

# relect nearby fireballs

execute as @n[distance=..35,tag=!in.reflected,predicate=incendium:is/left_owner,type=fireball] at @s on origin if entity @s[distance=4..,type=ghast] as @n[distance=..1,tag=!in.reflected,predicate=incendium:is/left_owner,type=fireball] run tag @s add in.pyre_ghastling_target
execute if entity @s[tag=!in.baby] if predicate incendium:chance/33_percent if entity @n[distance=..35,tag=!in.reflected,tag=in.pyre_ghastling_target,predicate=incendium:is/left_owner,type=fireball] positioned ~ ~0.6 ~ facing entity @n[distance=..35,tag=!in.reflected,tag=in.pyre_ghastling_target,predicate=incendium:is/left_owner,type=fireball] feet run function incendium:entity/pyre_ghastling/ray/start
execute if entity @s[tag=in.baby] if predicate incendium:chance/10_percent if entity @n[distance=..35,tag=!in.reflected,tag=in.pyre_ghastling_target,predicate=incendium:is/left_owner,type=fireball] positioned ~ ~0.6 ~ facing entity @n[distance=..35,tag=!in.reflected,tag=in.pyre_ghastling_target,predicate=incendium:is/left_owner,type=fireball] feet run function incendium:entity/pyre_ghastling/ray/start

tag @n[tag=in.pyre_ghastling_target,type=fireball] remove in.pyre_ghastling_target

scoreboard players set @s in.storage 0