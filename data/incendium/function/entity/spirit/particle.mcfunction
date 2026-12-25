


particle minecraft:dust{color:[0.5, 0.5, 0.5], scale:1.0} ^0 ^0.5 ^-0.25 0.25 0.25 0.25 0.025 4 normal @a[distance=..128]
$execute anchored eyes run particle minecraft:dust{color:[$(color1), $(color2), $(color3)], scale:1.0} ^-0.2 ^ ^0.1 0 0 0 0 1 normal @a[distance=..128]
$execute anchored eyes run particle minecraft:dust{color:[$(color1), $(color2), $(color3)], scale:1.0} ^0.2 ^ ^0.1 0 0 0 0 1 normal @a[distance=..128]

execute if entity @s[tag=in.spirit_enderman] run particle minecraft:dragon_breath ^0 ^ ^-0.15 0.15 0.15 0.15 0.025 1 normal @a[distance=..128]
execute if entity @s[tag=in.spirit_wither_skeleton] run particle minecraft:smoke ^0 ^-0.3 ^-0.15 0.15 0.15 0.15 0.025 2 normal @a[distance=..128]
