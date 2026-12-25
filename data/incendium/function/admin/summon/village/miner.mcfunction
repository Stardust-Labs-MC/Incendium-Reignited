summon piglin ~ ~ ~ {Tags:["in.village_miner","in.village_piglin"],equipment:{head:{count:1b, id:"iron_helmet",components:{enchantments:{"incendium:technical/entity/village_ai":1},enchantment_glint_override:false}},mainhand:{count:1b, id:"minecraft:golden_pickaxe"}}}

execute as @n[type=piglin,distance=..2,tag=in.village_miner,tag=!in.checked] run function incendium:entity/villagers/init/init