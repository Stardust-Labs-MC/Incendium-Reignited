summon minecraft:blaze ~ ~ ~ {Tags:["in.sentry"],attributes:[{id:scale,base:1.5},{id:max_health,base:40},{id:armor,base:10},{id:follow_range,base:25}],Health:40,equipment:{feet:{id:"minecraft:clock",count:1,components:{"minecraft:enchantments":{"incendium:technical/entity/sentry":1}}},mainhand:{id:"totem_of_undying",count:1}}}


execute as @n[type=blaze,tag=in.sentry,distance=..1,tag=!in.checked] run function incendium:entity/pipeline/sentry/init