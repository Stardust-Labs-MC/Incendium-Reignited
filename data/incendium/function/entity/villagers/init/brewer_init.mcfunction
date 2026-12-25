# @s: village brewer

tag @s add in.checked

data modify entity @s CustomName set value {translate:"incendium.mob.village.brewer.name",fallback:"Village Brewer"}
data modify entity @s DeathLootTable set value "incendium:entity/villagers/brewer"
data modify entity @s equipment set value {chest:{id:"leather_chestplate",count: 1,components:{enchantments:{"incendium:technical/entity/village_ai":1},enchantment_glint_override:false,dyed_color:8853699}},mainhand:{count:1b, id:"minecraft:potion", components:{potion_contents:"minecraft:water"}}}


