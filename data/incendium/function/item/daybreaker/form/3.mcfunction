execute anchored eyes run particle minecraft:enchant ^ ^ ^2 0.3 0.05 0.3 0.1 50 normal @a[distance=..128]
execute anchored eyes run particle minecraft:sweep_attack ^ ^ ^2 0.25 0.25 0.25 0.1 1 normal @a[distance=..128]
playsound entity.player.attack.knockback player @a[distance=..12] ~ ~ ~ 1.2 1.3

scoreboard players set @s in.db_combo 12

item modify entity @s weapon.mainhand incendium:daybreaker/form3