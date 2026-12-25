# from (adv): technical/take
advancement revoke @s only incendium:technical/take_placed_weapon/scarlet_or_sacrifice

function incendium:entity/placed_weapon/take

execute if score %spawnitems_greatsword_of_sacrifice in.config matches 0 if score %spawnitems_scarlet_rapier in.config matches 0 run return run kill @n[type=armor_stand,distance=..20,tag=in.placed_weapon_scarlet_or_sacrifice]

playsound minecraft:item.armor.equip_iron player @a[distance=..64] ~ ~ ~ .5 .5
playsound minecraft:block.trial_spawner.spawn_item_begin player @a[distance=..90] ~ ~ ~ 4 .7 0.1

# warning noise
playsound minecraft:ambient.cave player @a[distance=..160] ~ ~ ~ 5 0.9 0.888
playsound minecraft:ambient.cave player @a[distance=..160] ~ ~ ~ 5 0.9 0.888
playsound minecraft:ambient.cave player @a[distance=..160] ~ ~ ~ 5 0.75 0.888
playsound minecraft:ambient.cave player @a[distance=..160] ~ ~ ~ 5 0.75 0.888
playsound minecraft:ambient.cave player @a[distance=..160] ~ ~ ~ 5 0.75 0.888
playsound minecraft:ambient.cave player @a[distance=..160] ~ ~ ~ 5 0.5 0.888
playsound minecraft:ambient.cave player @a[distance=..160] ~ ~ ~4 5 0.5 0.888
playsound minecraft:ambient.cave player @a[distance=..160] ~ ~ ~4 5 0.5 0.888

effect give @a[distance=..16] darkness 3 0 true


execute as @n[type=armor_stand,distance=..20,tag=in.placed_weapon_scarlet_or_sacrifice] at @s positioned ^.15 ^1 ^-.1 run function incendium:entity/placed_weapon/scarlet_or_sacrifice/take_as_armor_stand


