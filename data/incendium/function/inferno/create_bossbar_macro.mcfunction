

$bossbar add incendium:inferno_$(bossbar) [{"translate":"incendium.blank","with": [{"translate": "incendium.inferno","color": "white","font": "incendium:tooltip","italic": false}],"fallback":"Hovering Inferno",font:"minecraft:default","color":"#FF8000"},{"translate":"incendium.blank","with": [{"translate": "incendium.empty","color": "white","font": "incendium:tooltip","italic": false}],"fallback":" ",font:"minecraft:default","color":"#FF8000"}]

$bossbar set incendium:inferno_$(bossbar) name [{"translate":"incendium.blank","with": [{"translate": "incendium.inferno","color": "white","font": "incendium:tooltip","italic": false}],"fallback":"Hovering Inferno",font:"minecraft:default","color":"#FF8000"},{"translate":"incendium.blank","with": [{"translate": "incendium.empty","color": "white","font": "incendium:tooltip","italic": false}],"fallback":" ",font:"minecraft:default","color":"#FF8000"}]
$bossbar set incendium:inferno_$(bossbar) color yellow
$execute store result bossbar incendium:inferno_$(bossbar) max run data get entity @s data.inferno_health
$execute store result bossbar incendium:inferno_$(bossbar) value run data get entity @s data.inferno_health

