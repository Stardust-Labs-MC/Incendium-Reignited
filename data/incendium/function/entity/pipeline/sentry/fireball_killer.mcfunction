

# kill blaze fire charges
execute as @e[distance=..20,type=small_fireball] on origin if entity @s[tag=in.sentry] as @n[type=small_fireball,distance=..12] run kill @s

