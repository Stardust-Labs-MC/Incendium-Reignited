# @s: sanctum guardian

data modify entity @s CustomName set value {translate:"incendium.mob.sanctum.guardian.name",fallback:"Sanctum Guardian", "color": "#DAA520"}

data modify entity @s equipment set value {feet:{id:"minecraft:iron_boots",count:1b,components:{enchantments:{blast_protection:15,"incendium:technical/entity/sanctum/guardian":1}}},legs:{id:"minecraft:iron_leggings",count:1b,components:{enchantments:{blast_protection:15}}},chest:{id:"minecraft:iron_chestplate",count:1b,components: {enchantments:{blast_protection:15}}},head:{id:"minecraft:netherite_helmet",count:1b,components:{enchantments:{blast_protection:15}}}}
execute if score %spawnitems_holy_wrath in.config matches 0 run data modify entity @s equipment.mainhand set value {"id":crossbow, count: 1, components:{enchantments:{"minecraft:multishot":1,"minecraft:flame":1}}}
execute if score %spawnitems_holy_wrath in.config matches 1 run loot replace entity @s weapon.mainhand loot incendium:item/weapon/holy_wrath
data modify entity @s PersistenceRequired set value 1b


execute if score %spawnitems_holy_wrath in.config matches 1 run data modify entity @s DeathLootTable set value "incendium:item/weapon/holy_wrath"

tag @s add in.ticking_entity
tag @s add in.checked
