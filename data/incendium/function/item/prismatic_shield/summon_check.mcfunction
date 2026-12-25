



execute if score @s in.prismatic matches 0..4 run title @s actionbar [{text:"□ □ □ □ □", "color":"#4b4341", "bold": true}]

execute if score @s in.prismatic matches 5 run playsound block.beacon.activate player @s ~ ~ ~ 1.4 1.6
title @s[scores={in.prismatic=5..9}] actionbar [{text:"🗡", "color":"#bf18dc", "bold": true},{text:" □ □ □ □", "color":"#4b4341", "bold": true}]

execute if score @s in.prismatic matches 10 run playsound block.beacon.activate player @s ~ ~ ~ 1.4 1.7
title @s[scores={in.prismatic=10..14}] actionbar [{text:"🗡 🗡", "color":"#bf18dc", "bold": true},{text:" □ □ □", "color":"#4b4341", "bold": true}]

execute if score @s in.prismatic matches 15 run playsound block.beacon.activate player @s ~ ~ ~ 1.4 1.8
title @s[scores={in.prismatic=15..19}] actionbar [{text:"🗡 🗡 🗡", "color":"#bf18dc", "bold": true},{text:" □ □", "color":"#4b4341", "bold": true}]

execute if score @s in.prismatic matches 20 run playsound block.beacon.activate player @s ~ ~ ~ 1.4 1.9
title @s[scores={in.prismatic=20..24}] actionbar [{text:"🗡 🗡 🗡 🗡", "color":"#bf18dc", "bold": true},{text:" □", "color":"#4b4341", "bold": true}]

execute if score @s in.prismatic matches 25 run playsound block.beacon.activate player @s ~ ~ ~ 1.4 2
title @s[scores={in.prismatic=25}] actionbar [{text:"🗡 🗡 🗡 🗡 🗡", "color":"#bf18dc", "bold": true}]