
item modify entity @s weapon.mainhand incendium:scarlet/reset
particle minecraft:item{item:redstone} ~ ~1 ~ 0 0 0 0.1 150 normal @a[distance=..128]
playsound minecraft:entity.evoker.cast_spell player @a[distance=..16] ~ ~ ~ 2 1
playsound minecraft:entity.zombie.converted_to_drowned player @a[distance=..16] ~ ~ ~ 0.75 1.25
effect give @s regeneration 4 1
effect give @s[predicate=incendium:chance/50_percent] instant_health