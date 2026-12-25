
tag @s add in.checked

data modify entity @s CustomName set value {translate:"incendium.mob.sanctum.illusionist.name",fallback:"Sanctum Illusionist"}


data modify entity @s attributes set value [{id:"minecraft:max_health",base:30}]
data modify entity @s Health set value 30
data modify entity @s equipment set value {mainhand:{id:"minecraft:bow",count:1,components:{enchantments:{power:2,punch:2}}},offhand:{id:"spectral_arrow",count:1}}

execute if score %spawnitems_scroll_of_returning in.config matches 1 run data modify entity @s DeathLootTable set value "incendium:item/tool/scroll_of_returning"

