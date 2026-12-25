# @s: pyro fireball marker

scoreboard players add @s in.lifetime 1

particle minecraft:flame ~ ~ ~ .1 .1 .1 0.1 10 normal @a[distance=..128]
particle trial_spawner_detection ~ ~ ~ 0.6 0.6 0.6 0.1 2 normal @a[distance=..128]
playsound block.campfire.crackle hostile @a[distance=..15] ~ ~ ~ 2 0.85


tp @s ^ ^ ^0.55

execute at @s unless block ~ ~ ~ #incendium:air run function incendium:entity/castle/pyro/fireball/explode
execute at @s if entity @e[type=!#incendium:other,tag=!in.castle,tag=!in.pyro,distance=..2,predicate=incendium:player/gamemode_living] run function incendium:entity/castle/pyro/fireball/explode

# loop until the attack ends
execute at @s if score @s in.lifetime matches ..24 if block ~ ~ ~ #incendium:air run schedule function incendium:entity/castle/pyro/fireball/loop 1t replace

execute at @s if score @s in.lifetime matches 25.. run function incendium:entity/castle/pyro/fireball/explode
execute at @s if score @s in.lifetime matches 25.. run return run kill @s
