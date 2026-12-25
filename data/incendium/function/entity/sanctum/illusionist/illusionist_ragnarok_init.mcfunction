
tag @s add in.checked

data modify entity @s CustomName set value {translate:"incendium.mob.sanctum.illusionist.name",fallback:"Sanctum Illusionist"}

data modify entity @s equipment set value {offhand:{id:"spectral_arrow",count:1}}
execute if score %spawnitems_ragnarok in.config matches 0 run data modify entity @s equipment.mainhand set value {"id":bow, count: 1, components:{enchantments:{"minecraft:power":3,"minecraft:flame":1}}}
execute if score %spawnitems_ragnarok in.config matches 1 run loot replace entity @s weapon.mainhand loot incendium:item/weapon/ragnarok
data merge entity @s {Health:50f,attributes:[{id:"minecraft:max_health",base:50f}]}

execute if score %spawnitems_ragnarok in.config matches 1 run data modify entity @s DeathLootTable set value "incendium:item/weapon/ragnarok"
