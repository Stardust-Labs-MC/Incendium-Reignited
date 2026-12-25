#> from  ENCHANT incendium:technical/entity/castle/alchemist


## equip different potions based on diferrent conditions



execute store result score @s in.random run random value 1..10

# randomly choose a potion for a normie alone mob
execute if entity @s[tag=in.alone_target,scores={in.random=1..4}] run function incendium:entity/castle/alchemist/action/equip/poison
execute if entity @s[tag=in.alone_target,scores={in.random=5..8}] run function incendium:entity/castle/alchemist/action/equip/harming
execute if entity @s[tag=in.alone_target,scores={in.random=9}] run function incendium:entity/castle/alchemist/action/equip/weakness
execute if entity @s[tag=in.alone_target,scores={in.random=10}] run function incendium:entity/castle/alchemist/action/equip/slowness

# randomly choose a potion for a undead alone mob
execute if entity @s[tag=in.undead_target,scores={in.random=1..6}] run function incendium:entity/castle/alchemist/action/equip/healing
execute if entity @s[tag=in.undead_target,scores={in.random=7..8}] run function incendium:entity/castle/alchemist/action/equip/weakness
execute if entity @s[tag=in.undead_target,scores={in.random=9..10}] run function incendium:entity/castle/alchemist/action/equip/slowness

# randomly choose a potion for a target near a castle mob or a castle mob near the target
execute if entity @s[tag=in.target_ally_close,scores={in.random=1..5}] run function incendium:entity/castle/alchemist/action/equip/slowness
execute if entity @s[tag=in.target_ally_close,scores={in.random=6..10}] run function incendium:entity/castle/alchemist/action/equip/weakness

# randomly choose a potion for a castle mob far from the target who needs help
execute if entity @s[tag=in.target_ally_on_fire,scores={in.random=1..10}] if entity @n[type=#incendium:piglins,tag=in.valid_target,distance=..12,predicate=incendium:effect/on_fire,predicate=!incendium:effect/fire_resistance] run function incendium:entity/castle/alchemist/action/equip/fir_res


scoreboard players reset @s in.random

