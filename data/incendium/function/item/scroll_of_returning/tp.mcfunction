# from: item/scroll_of_returning/success
# @s: player

data modify entity @s[type=!player] PortalCooldown set value 500
$execute in minecraft:overworld run tp @s $(x) $(y) $(z)

# Fancy message and particles post-tp
execute at @s run particle large_smoke ~ ~ ~ 0 0 0 0.1 50
execute at @s run particle dust_color_transition{from_color:[0.5f,0.2f,0.66f], scale:4.0, to_color:[1.0f,0.5f,0.0f]} ~ ~.5 ~ 0.25 0.5 0.25 0.35 25
execute at @s run playsound entity.illusioner.mirror_move master @a[distance=.24] ~ ~ ~ 1 0.80



kill @s[tag=in.warp_space]
