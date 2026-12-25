#> from: incendium:inferno/boss/fire_bomb/events
tp @s[type=blaze] ~ ~ ~ facing entity @p[predicate=!incendium:player/creative_spectator,distance=..32]



tellraw @a[tag=in.debug] [{"text":"Incendium: ","color":"#bf643d"},{"text":"[inferno shoot fire bomb]","color": "gray","italic": true}]

particle flame ~ ~ ~ 0 0 0 .1 10 force @a[distance=..64]
particle flame ~ ~ ~ 0 0 0 .2 5 force @a[distance=..64]

particle trial_spawner_detection ~ ~ ~ 0 0 0 .2 30 force @a[distance=..64]

particle large_smoke ~ ~ ~ 0 0 0 .2 10 force @a[distance=..64]


playsound entity.blaze.shoot hostile @a[distance=..32] ~ ~ ~ 2 .9


$summon marker ^ ^ ^1 {Tags:["in.inferno_entity","in.inferno_firebomb","in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)"]}

$execute as @n[type=marker,tag=in.inferno_firebomb,tag=!in.checked,distance=..2,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run function incendium:inferno/boss/inferno_entity_init

#slight rotation randomization

execute store result score #randomizer in.storage run random value 1..10

execute at @s if score #randomizer in.storage matches 1 run rotate @s ~40 ~
execute at @s if score #randomizer in.storage matches 2 run rotate @s ~30 ~
execute at @s if score #randomizer in.storage matches 3 run rotate @s ~0 ~
execute at @s if score #randomizer in.storage matches 4 run rotate @s ~20 ~
execute at @s if score #randomizer in.storage matches 5 run rotate @s ~10 ~
execute at @s if score #randomizer in.storage matches 6 run rotate @s ~-10 ~
execute at @s if score #randomizer in.storage matches 7 run rotate @s ~-20 ~
execute at @s if score #randomizer in.storage matches 8 run rotate @s ~-30 ~
execute at @s if score #randomizer in.storage matches 9 run rotate @s ~-40 ~
execute at @s if score #randomizer in.storage matches 10 run rotate @s ~ ~


$data modify entity @n[type=marker,tag=in.inferno_firebomb,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] Rotation set from entity @s Rotation
$data modify entity @n[type=marker,tag=in.inferno_firebomb,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] Rotation[1] set value 0f


rotate @s ~ ~