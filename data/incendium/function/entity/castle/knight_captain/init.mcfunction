# from: ../mob/init
# @s: knight_captain

data modify entity @s CustomName set value {translate:"incendium.mob.castle.knight_captain.name",fallback:"Piglin Knight Captain"}

data merge entity @s {equipment:{feet:{id: "minecraft:netherite_boots", count: 1b,"components": {"minecraft:enchantments":{"incendium:technical/entity/castle/knight":1},"minecraft:trim": {"material": "minecraft:gold","pattern": "minecraft:bolt"}}}, legs:{id: "minecraft:netherite_leggings", count: 1b,"components": {"minecraft:trim": {"material": "minecraft:gold","pattern": "minecraft:silence"}}}, chest:{id: "minecraft:netherite_chestplate", count: 1b, count: 1b,"components": {"minecraft:trim": {"material": "minecraft:gold","pattern": "minecraft:eye"}}},head:{id:red_banner,count:1,components:{"minecraft:banner_patterns":[{"pattern":"gradient","color":"yellow"},{"pattern":"curly_border","color":"black"},{"pattern":"small_stripes","color":"black"},{"pattern":"triangles_bottom","color":"red"},{"pattern":"cross","color":"black"},{"pattern":"triangles_top","color":"yellow"},{"pattern":"piglin","color":"yellow"}]}}, mainhand:{id: "minecraft:netherite_sword", count: 1b}}}
execute if score %spawnitems_withersbane in.config matches 1 run loot replace entity @s weapon.mainhand loot incendium:item/weapon/withersbane
execute if score %spawnitems_withersbane in.config matches 1 run data modify entity @s DeathLootTable set value "incendium:item/weapon/withersbane"
execute if score %spawnitems_withersbane in.config matches 0 run data modify entity @s equipment.mainhand set value {id:golden_sword,count:1,components:{enchantments:{smite:5}}}

data modify entity @s attributes set value [{base: 5.0d, id: "minecraft:attack_damage"}, {base: 2.0d, id: "minecraft:attack_knockback"}, {base: 0.2, id: "minecraft:knockback_resistance"}, {base: 50, id: "minecraft:max_health"},{base:1.1, id:"minecraft:scale"}]


data modify entity @s Health set value 50
execute store result score @s in.mob_health run data get entity @s Health

