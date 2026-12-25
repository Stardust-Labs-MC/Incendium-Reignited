summon piglin ~ ~ ~ {Tags:["in.village_civilian","in.village_piglin"],equipment:{feet:{count:1b, id:"minecraft:leather_boots",components:{enchantments:{"incendium:technical/entity/village_ai":1},enchantment_glint_override:false}}}}

execute as @n[type=piglin,distance=..2,tag=in.village_civilian,tag=!in.checked] run function incendium:entity/villagers/init/init