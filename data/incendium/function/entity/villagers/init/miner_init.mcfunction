# @s: village miner

tag @s add in.checked

data modify entity @s CustomName set value {translate:"incendium.mob.village.miner.name",fallback:"Village Miner"}
data modify entity @s DeathLootTable set value "incendium:entity/villagers/miner"
data modify entity @s equipment set value {head:{count:1b, id:"iron_helmet",components:{enchantments:{"incendium:technical/entity/village_ai":1},enchantment_glint_override:false}},mainhand:{count:1b, id:"minecraft:golden_pickaxe"}}
data modify entity @s drop_chances.mainhand set value 0.4f


