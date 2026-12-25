
particle block{block_state:{id:amethyst_cluster}} ~ ~ ~ 3.0 7.0 3.0 1 140 normal @a[distance=..128]
execute unless score @s in.damage matches 4.. run playsound block.amethyst_cluster.hit block @a[distance=..16] ~ ~ ~ 1.7 1 1

execute if score @s in.damage matches 4.. run playsound block.amethyst_cluster.break block @a[distance=..16] ~ ~ ~ 1.7 1 1
$execute if score @s in.damage matches 4.. as @e[type=#incendium:crytsal_parts,tag=in.voltaic_crystal,tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] run kill @s

scoreboard players add @s in.damage 1
