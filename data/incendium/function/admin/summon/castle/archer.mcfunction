summon minecraft:piglin ~ ~ ~ {Tags: ["in.castle", "in.archer"],equipment:{mainhand:{id: "minecraft:crossbow", count: 1b,components:{enchantments:{"incendium:technical/entity/castle/archer":1},enchantment_glint_override:false}},head:{id:"minecraft:netherite_helmet",count:1,components:{"minecraft:trim":{pattern:bolt,material:gold},enchantments:{blast_protection:1,projectile_protection:1},enchantment_glint_override:false}}}}

execute as @n[distance=..0.1,type=piglin,tag=!in.checked,tag=in.archer] run function incendium:entity/init

