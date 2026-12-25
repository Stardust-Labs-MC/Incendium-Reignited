# @s: withered scientist


tag @s add in.checked
team join in.withered @s

data modify entity @s CustomName set value {translate:"incendium.mob.withered.scientist.name",fallback:"Withered Scientist"}

data modify entity @s DeathLootTable set value 'incendium:entity/ruined_lab_withered_skeletons'
data remove entity @s equipment.mainhand
data modify entity @s equipment.head set value {id:leather_helmet,components:{dyed_color:[1,1,1],trim:{pattern:bolt,material:copper}}}
attribute @s scale base set 0.9
attribute @s max_health base set 20
data modify entity @s Health set value 20
