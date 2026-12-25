# from: ./shot
# @s: pyro fireball marker summon

stopsound @a[distance=..40] * item.crossbow.shoot
playsound minecraft:entity.blaze.shoot player @a[distance=..15] ~ ~ ~ 2 0.6

execute on origin run tag @s add in.pyro_fireball_user

# summons the marker for the fireball or multiple if in multishot mode
execute anchored eyes run summon marker ^ ^ ^0.35 {Tags:["in.pyro_fireball","in.pyro_fireball_main"]}
execute anchored eyes on origin if entity @s[tag=in.multishot_pyro] run summon marker ^ ^ ^0.35 {Tags:["in.pyro_fireball","in.pyro_fireball_left"]}
execute anchored eyes on origin if entity @s[tag=in.multishot_pyro] run summon marker ^ ^ ^0.35 {Tags:["in.pyro_fireball","in.pyro_fireball_right"]}
execute on origin if entity @s[tag=in.multishot_pyro] run tag @s remove in.multishot_pyro


kill @s[type=#arrows]

execute as @e[type=marker,tag=!in.checked,tag=in.pyro_fireball,distance=..3] run function incendium:entity/castle/pyro/fireball/marker_init


