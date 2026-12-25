

data modify entity @s CustomName set value {translate:"incendium.mob.pipeline.sentry.name",fallback:"Pipeline Sentry"}
data modify entity @s PersistenceRequired set value 1b
data modify entity @s Silent set value 1b
data merge entity @s {attributes:[{id:scale,base:1.5},{id:max_health,base:40},{id:armor,base:10},{id:follow_range,base:25}],Health:40}
data modify entity @s equipment set value {feet:{id:"minecraft:clock",count:1,components:{"minecraft:enchantments":{"incendium:technical/entity/sentry":1}}},mainhand:{id:"totem_of_undying",count:1}}
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.0,mainhand:0.0,offhand:0.0,body:0.0,}
team join in.pipeline @s

tag @s add in.pipeline
tag @s add in.sentry
tag @s add in.checked

data modify entity @s DeathLootTable set value 'incendium:entity/sentry'