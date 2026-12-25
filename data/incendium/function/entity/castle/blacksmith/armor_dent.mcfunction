

playsound minecraft:entity.item.break player @a[distance=..30] ~ ~ ~ 1.5 0.6 0.75

# will pick a random peice of armor equiped to effect
execute store result score @s in.random run random value 1..4

execute if entity @s[predicate=incendium:wearing/head] if score @s in.random matches 1 run return run function incendium:entity/castle/blacksmith/armor_dent_macro {slot:head}
execute if entity @s[predicate=incendium:wearing/chest] if score @s in.random matches 2 run return run function incendium:entity/castle/blacksmith/armor_dent_macro {slot:chest}
execute if entity @s[predicate=incendium:wearing/legs] if score @s in.random matches 3 run return run function incendium:entity/castle/blacksmith/armor_dent_macro {slot:legs}
execute if entity @s[predicate=incendium:wearing/boots] if score @s in.random matches 4 run return run function incendium:entity/castle/blacksmith/armor_dent_macro {slot:feet}

scoreboard players reset @s in.random

# if the randomly picked slot does not have armor equiped then 
# it will resort a pre set order of chest -> legs -> head -> boots
execute if entity @s[predicate=incendium:wearing/chest] run return run function incendium:entity/castle/blacksmith/armor_dent_macro {slot:chest}
execute if entity @s[predicate=incendium:wearing/legs] run return run function incendium:entity/castle/blacksmith/armor_dent_macro {slot:legs}
execute if entity @s[predicate=incendium:wearing/head] run return run function incendium:entity/castle/blacksmith/armor_dent_macro {slot:head}
execute if entity @s[predicate=incendium:wearing/boots] run return run function incendium:entity/castle/blacksmith/armor_dent_macro {slot:feet}

