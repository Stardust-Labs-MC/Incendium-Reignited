summon minecraft:piglin_brute ~ ~ ~ {Tags: ["in.castle", "in.knight", "in.knight_basic"], equipment: {feet:{id: "minecraft:iron_boots", count: 1b}, legs:{id: "minecraft:iron_leggings", count: 1b,"components": {"minecraft:trim": {"material": "minecraft:iron","pattern": "minecraft:silence"}}}, chest:{id: "minecraft:golden_chestplate", count: 1b, count: 1b,"components": {"minecraft:trim": {"material": "minecraft:gold","pattern": "minecraft:snout"}}}, mainhand:{id: "minecraft:golden_sword", count: 1b}}}

execute as @n[distance=..0.1,tag=!in.checked,tag=in.knight,tag=in.knight_basic,type=piglin_brute] run function incendium:entity/init

