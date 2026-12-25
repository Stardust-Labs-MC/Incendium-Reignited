# from: ../mob/init
# @s: knight

data modify entity @s CustomName set value {translate:"incendium.mob.castle.knight.name",fallback:"Piglin Knight"}
data modify entity @s DeathLootTable set value "incendium:entity/castle/knight"

data merge entity @s[tag=in.knight_basic] {equipment:{feet:{id: "minecraft:iron_boots", count: 1b,components:{enchantments:{"incendium:technical/entity/castle/knight":1},enchantment_glint_override:false,"minecraft:trim": {"material": "minecraft:iron","pattern": "minecraft:silence"}}}, legs:{id: "minecraft:iron_leggings", count: 1b,"components": {"minecraft:trim": {"material": "minecraft:iron","pattern": "minecraft:silence"}}}, chest:{id: "minecraft:golden_chestplate", count: 1b,"components": {"minecraft:attribute_modifiers":[{amount:1,operation:"add_value",display:{type:"default"},id:"armor",type:"armor"}],"minecraft:trim": {"material": "minecraft:gold","pattern": "minecraft:snout"}}}}}
data merge entity @s[tag=in.knight_elite] {equipment:{feet:{id: "minecraft:netherite_boots", count: 1b,components:{"minecraft:attribute_modifiers":[{amount:1,operation:"add_value",display:{type:"default"},id:"armor",type:"armor"}],enchantments:{"incendium:technical/entity/castle/knight":1},enchantment_glint_override:false,"minecraft:trim": {"material": "minecraft:gold","pattern": "minecraft:bolt"}}}, legs:{id: "minecraft:golden_leggings", count: 1b,"components": {"minecraft:trim": {"material": "minecraft:gold","pattern": "minecraft:silence"}}}, chest:{id: "minecraft:netherite_chestplate", count: 1b,"components": {"minecraft:trim": {"material": "minecraft:gold","pattern": "minecraft:shaper"}}},  head:{id: "minecraft:netherite_helmet", count: 1b,components:{"minecraft:attribute_modifiers":[{amount:1,operation:"add_value",display:{type:"default"},id:"armor",type:"armor"}]}}}}


data modify entity @s attributes set value [{base: 7.0d, id: "minecraft:attack_damage"}, {base: 1.0d, id: "minecraft:attack_knockback"}, {base: 40, id: "minecraft:max_health"}]

attribute @s[tag=in.knight_elite] knockback_resistance base set 0.2
attribute @s[tag=in.knight_elite] attack_knockback base set 2

data modify entity @s Health set value 40
execute store result score @s in.mob_health run data get entity @s Health

execute store result score @s in.random run random value 1..2

execute if score @s in.random matches 1 run tag @s add in.fire_man
execute if score @s in.random matches 2 run tag @s add in.milk_man

scoreboard players reset @s in.random