$execute if block ~ ~ ~ $(block) run return run function incendium:item/restless_nature/place

scoreboard players add $distance in.dummy 1

$execute if score $distance in.dummy matches ..80 positioned ^ ^ ^0.1 run function incendium:item/restless_nature/find_block {block:$(block)}