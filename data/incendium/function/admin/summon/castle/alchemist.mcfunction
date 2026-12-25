summon piglin_brute ~ ~ ~ {Tags:["in.castle","in.alchemist"],equipment:{feet:{id:"minecraft:leather_boots",count:1,components:{"minecraft:dyed_color":1673839,"enchantments":{"incendium:technical/entity/castle/alchemist": 1},enchantment_glint_override:false,"minecraft:trim":{material:"minecraft:quartz",pattern:"minecraft:flow"}}},legs:{id:"minecraft:iron_leggings",count:1,components:{"minecraft:dyed_color":1673839,"minecraft:trim":{material:"minecraft:amethyst",pattern:"minecraft:silence"}}},chest:{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:dyed_color":1673839,"minecraft:trim":{material:"minecraft:quartz",pattern:"minecraft:sentry"}}}}}

execute as @n[distance=..0.1,tag=!in.checked,tag=in.alchemist,type=piglin_brute] run function incendium:entity/init

