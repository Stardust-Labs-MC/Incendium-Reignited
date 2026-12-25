# from: ./shot/find     
# @s: marker

# the branching explosions from the active marker
scoreboard players set @s in.spell_cd 4
execute store result score @s in.random run random value 1..28



execute if score @s in.random matches 1 positioned ~ ~0.1 ~ rotated 0 -90 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 2 positioned ~ ~0.1 ~ rotated 0 -45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 3 positioned ~ ~0.1 ~ rotated 90 -45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 4 positioned ~ ~0.1 ~ rotated 180 -45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 5 positioned ~ ~0.1 ~ rotated 270 -45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 6 positioned ~ ~0.1 ~ rotated 315 -45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 7 positioned ~ ~0.1 ~ rotated 45 -45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 8 positioned ~ ~0.1 ~ rotated 135 -45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 9 positioned ~ ~0.1 ~ rotated 180 -45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 10 positioned ~ ~0.1 ~ rotated 225 -45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 11 positioned ~ ~0.1 ~ rotated 0 45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 12 positioned ~ ~0.1 ~ rotated 90 45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 13 positioned ~ ~0.1 ~ rotated 180 45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 14 positioned ~ ~0.1 ~ rotated 270 45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 15 positioned ~ ~0.1 ~ rotated 315 45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 16 positioned ~ ~0.1 ~ rotated 45 45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 17 positioned ~ ~0.1 ~ rotated 135 45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 18 positioned ~ ~0.1 ~ rotated 180 45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 19 positioned ~ ~0.1 ~ rotated 225 45 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 20 positioned ~ ~0.1 ~ rotated 0 0 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 21 positioned ~ ~0.1 ~ rotated 90 0 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 22 positioned ~ ~0.1 ~ rotated 180 0 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 23 positioned ~ ~0.1 ~ rotated 270 0 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 24 positioned ~ ~0.1 ~ rotated 315 0 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 25 positioned ~ ~0.1 ~ rotated 45 0 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 26 positioned ~ ~0.1 ~ rotated 135 0 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 27 positioned ~ ~0.1 ~ rotated 180 0 run function incendium:item/sentrys_wrath/short_lightning/start_ray
execute if score @s in.random matches 28 positioned ~ ~0.1 ~ rotated 225 0 run function incendium:item/sentrys_wrath/short_lightning/start_ray


playsound minecraft:block.respawn_anchor.deplete player @a[distance=..40] ~ ~ ~ 1.0 2.0 0.4
playsound minecraft:entity.wither.break_block player @a[distance=..40] ~ ~ ~ 1 0.85 0.3
playsound minecraft:block.respawn_anchor.deplete player @a[distance=..40] ~ ~ ~ 1.0 0.5 0.4


