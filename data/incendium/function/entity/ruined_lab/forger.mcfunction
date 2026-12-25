# @s: withered skeleton


tag @s add in.checked
team join in.withered @s

data modify entity @s CustomName set value {translate:"incendium.mob.withered.forger.name",fallback:"Withered Forger"}

data modify entity @s DeathLootTable set value 'incendium:entity/ruined_lab_withered_skeletons'
attribute @s movement_speed base set 0.24
attribute @s max_health base set 20
data modify entity @s Health set value 20


data modify entity @s equipment set value {chest:{id:"iron_chestplate",components:{trim:{pattern:"silence",material:copper}}},legs:{id:"iron_leggings",components:{trim:{pattern:"silence",material:copper}}},feet:{id:"copper_boots",components:{trim:{pattern:"bolt",material:iron}}}}
data modify entity @s equipment.mainhand set value {id:mace,components:{enchantments:{breach:2,knockback:1}}}




