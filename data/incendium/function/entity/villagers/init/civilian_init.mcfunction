# @s: piglin civilian

tag @s add in.checked

data modify entity @s CustomName set value {translate:"incendium.mob.village.civilian.name",fallback:"Piglin Civilian"}
data modify entity @s equipment set value {feet:{count:1b, id:"minecraft:leather_boots",components:{enchantments:{"incendium:technical/entity/village_ai":1},enchantment_glint_override:false}}}


