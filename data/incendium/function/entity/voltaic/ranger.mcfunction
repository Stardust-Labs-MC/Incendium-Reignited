# @s: Volatic Rangers

tag @s add in.checked
data modify entity @s CustomName set value {translate:"incendium.mob.voltaic.ranger.name",fallback:"Volatic Ranger"}
team join in.noname @s
data modify entity @s equipment.head set value {id:"minecraft:iron_helmet",count:1,components:{"minecraft:trim":{pattern:"minecraft:silence",material:"minecraft:amethyst"},enchantments:{"minecraft:protection":1,blast_protection:1,projectile_protection:1}}}
data modify entity @s equipment.mainhand set value {id:"minecraft:bow",count:1, components:{enchantments:{power:1,punch:1}}}
item replace entity @s armor.chest with air
item replace entity @s armor.legs with air
item replace entity @s armor.feet with air
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.00,mainhand:0.0,offhand:0.0,body:0.0,}




# set home pos
scoreboard players set @s in.radius_home 6

# set home pos (stationary rangers that are on platforms (cant have them falling))
execute if entity @s[tag=in.voltaic_ranger_stationary] run scoreboard players set @s in.radius_home 0
execute if entity @s[tag=in.voltaic_ranger_stationary] run attribute @s movement_speed base set 0.0
function incendium:entity/home_pos/get_home
