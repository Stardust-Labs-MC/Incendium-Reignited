#> from: this, incendium:inferno/boss/ground_strike/impact

scoreboard players add $raycast_run in.storage 1

rotate @s ~ ~

$execute run summon marker ^ ^ ^.5 {Tags:["in.inferno_entity","in.inferno_shockwave","in.inferno_temp","in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)"]}

execute as @n[type=marker,tag=in.inferno_temp] run rotate @s ~ 0

tag @n[type=marker,tag=in.inferno_temp] remove in.inferno_temp

execute unless score $raycast_run in.storage matches 120.. rotated ~3 ~ run return run function incendium:inferno/boss/ground_strike/wave_create with entity @s data

execute positioned ^ ^ ^.5 as @e[type=marker,tag=in.inferno_shockwave,tag=!in.checked,distance=..3] at @s run function incendium:inferno/boss/inferno_entity_init
