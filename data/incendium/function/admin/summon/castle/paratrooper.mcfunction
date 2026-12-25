summon piglin_brute ~ ~ ~ {Tags:["in.castle","in.paratrooper"],equipment:{mainhand:{id:"minecraft:iron_sword",count:1},offhand:{id:"minecraft:firework_rocket",count:1},feet:{id:"minecraft:iron_boots",count:1,components:{"minecraft:trim":{material:"minecraft:iron",pattern:"minecraft:snout"},"enchantments":{"incendium:technical/entity/castle/paratrooper": 1},enchantment_glint_override:false}},legs:{id:"minecraft:netherite_leggings",count:1,components:{"minecraft:trim":{material:"minecraft:iron",pattern:"minecraft:snout"}}},chest:{id:"minecraft:elytra",count:1},head:{id:"minecraft:netherite_helmet",count:1,components:{}}}}

execute as @n[distance=..0.1,type=piglin_brute,tag=!in.checked,tag=in.paratrooper] run function incendium:entity/init

