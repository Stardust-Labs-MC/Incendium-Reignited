# audio visuals
particle minecraft:instant_effect{color:[1,1,1]} ~ ~0.5 ~ 0 0 0 1 60 normal @a[distance=..128]

particle minecraft:instant_effect{color:[0.8,0.1,0.1],power:3} ~ ~0.5 ~ 0 0 0 2 20 normal @a[distance=..128]
particle minecraft:instant_effect{color:[0.1,0.8,0.1],power:3} ~ ~0.5 ~ 0 0 0 2 20 normal @a[distance=..128]
particle minecraft:instant_effect{color:[0.1,0.1,0.8],power:3} ~ ~0.5 ~ 0 0 0 2 20 normal @a[distance=..128]
particle minecraft:instant_effect{color:[0.8,0.8,0.1],power:3} ~ ~0.5 ~ 0 0 0 2 20 normal @a[distance=..128]
particle minecraft:instant_effect{color:[0.1,0.8,0.8],power:3} ~ ~0.5 ~ 0 0 0 2 20 normal @a[distance=..128]
particle minecraft:instant_effect{color:[0.8,0.1,0.8],power:3} ~ ~0.5 ~ 0 0 0 2 20 normal @a[distance=..128]



particle flash{color:[1,1,1,0]} ~ ~0.5 ~ 0 0 0 1 1 normal @a[distance=..128]
particle end_rod ~ ~0.5 ~ 0.0 0.0 0.0 0.3 70 normal @a[distance=..128]
playsound entity.generic.explode player @a[distance=..15] ~ ~ ~ 1 1

# hit nearby mobs and give them glowing
$execute as @e[type=!#incendium:other,distance=..1.85,predicate=!incendium:player/creative_spectator] unless entity @s[type=!#incendium:other,tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] run damage @s 7 incendium:holy_blight by @n[type=!#incendium:other,tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)]

$execute as @e[type=!#incendium:other,distance=..1.85,predicate=!incendium:player/creative_spectator] unless entity @s[type=!#incendium:other,tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4)] run effect give @s glowing 8 0 true








