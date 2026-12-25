# init (to allow piglins to randomly be assigned armor by mc)

execute as @s[type=minecraft:piglin_brute] run data modify entity @s equipment set value {mainhand:{"count":1,"id":golden_sword,components:{"minecraft:enchantments":{"minecraft:sharpness":1}}}}

execute as @s[type=minecraft:piglin] run loot replace entity @s weapon.mainhand loot incendium:technical/piglin_weapons


execute as @s[type=minecraft:piglin] run data modify entity @s IsBaby set value false
data modify entity @s PersistenceRequired set value true
data modify entity @s CanPickUpLoot set value false


