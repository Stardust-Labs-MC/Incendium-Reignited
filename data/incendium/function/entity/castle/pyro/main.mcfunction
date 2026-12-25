#> from  ENCHANT incendium:technical/entity/pyro
# @s: pyro actions


### Check if I see a player
execute on target run tag @s add in.valid_player
rotate @s facing entity @n[type=!#incendium:other,tag=in.valid_player,distance=..100] eyes
execute if entity @n[type=!#incendium:other,tag=in.valid_player,distance=..35] run tag @s add in.engaged_player

# random chance to leave multishot mode when no target nearby
execute if entity @s[tag=in.multishot_pyro] if predicate incendium:chance/7.5_percent unless entity @s[tag=in.engaged_player] run function incendium:entity/castle/pyro/leave_multi



# visuals
execute if entity @s[tag=in.engaged_player] run function incendium:entity/castle/pyro/visuals


# when on fire has chance to put the pryo in multishot mode
execute if entity @s[tag=!in.multishot_pyro,predicate=incendium:effect/on_fire] if predicate incendium:chance/20_percent if entity @s[tag=in.engaged_player] run function incendium:entity/castle/pyro/enter_multi


# if you get close pyro panic and start firing faster
execute if entity @s[tag=in.engaged_player] if entity @s[tag=!in.pyro_panic] if entity @n[type=!#incendium:other,tag=in.valid_player,distance=..5] run function incendium:entity/castle/pyro/enter_panic

execute if entity @s[tag=in.pyro_panic] unless entity @n[type=!#incendium:other,tag=in.valid_player,distance=..5] run function incendium:entity/castle/pyro/leave_panic


# unloads if not targeting anything
execute if predicate incendium:holding/loaded/mainhand unless entity @s[tag=in.engaged_player] run item modify entity @s weapon incendium:unload

execute as @e[type=!#incendium:other,tag=in.valid_player,distance=..100] run tag @s remove in.valid_player

