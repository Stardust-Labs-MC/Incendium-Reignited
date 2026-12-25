# from: ./shot
# @s: sentrys wrath marker summon

# set cd and grab rotation from owner
scoreboard players set @s in.item_cd 80
data modify storage incendium:temp temp.player.Rotation set from entity @s Rotation

# summon the sentry marker and set tag for glowing from arrow
execute if entity @s[tag=in.glowing] anchored eyes run summon marker ^ ^ ^0.35 {Tags:["in.sentrys_wrath","in.glowing"]}
execute if entity @s[tag=!in.glowing] anchored eyes run summon marker ^ ^ ^0.35 {Tags:["in.sentrys_wrath"]}
playsound minecraft:block.respawn_anchor.charge player @a[distance=..30] ~ ~ ~ 1.5 0.5
playsound minecraft:entity.ender_dragon.hurt player @a[distance=..30] ~ ~ ~ 1.5 0.75

# init the marker
execute as @n[distance=..5,tag=!in.checked,tag=in.sentrys_wrath,type=marker] at @s run function incendium:item/sentrys_wrath/init


