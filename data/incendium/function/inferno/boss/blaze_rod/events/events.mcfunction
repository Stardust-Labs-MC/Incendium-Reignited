scoreboard players add @s in.mob_tick 1


#teleport closer to pivot 
$execute if score @s in.mob_tick matches 5000..5040 unless entity @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=..1] facing entity @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=..32] feet run tp @s ^ ^ ^.5

    #made it to pivot? good. now go up up up!
    $execute if score @s[tag=!in.hovering_inferno_reached_pivot] in.mob_tick matches 5000..5040 if entity @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=..1] run tag @s add in.hovering_inferno_reached_pivot


$execute if score @s in.mob_tick matches 5000..5040 if entity @s[tag=in.hovering_inferno_reached_pivot] if entity @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=..3] run tp @s ~ ~.25 ~

#intro
execute if score @s in.mob_tick matches 5010..5044 run function incendium:inferno/boss/blaze_rod/events/intro


#############################################

#summon
execute if score @s in.mob_tick matches 5045 run function incendium:inferno/boss/blaze_rod/events/summon_circle {distance:-48}
execute if score @s in.mob_tick matches 5050 run function incendium:inferno/boss/blaze_rod/events/summon_at_shields {distance:-48}

execute if score @s in.mob_tick matches 5055 run function incendium:inferno/boss/blaze_rod/events/summon_at_shields {distance:-16}
execute if score @s in.mob_tick matches 5060 run function incendium:inferno/boss/blaze_rod/events/summon_at_shields {distance:-8}

#line summon
execute if score @s in.mob_tick matches 5139 at @s run rotate @s ~30 0
execute if score @s in.mob_tick matches 5140 run function incendium:inferno/boss/blaze_rod/events/summon_line {distance:-48}
execute if score @s in.mob_tick matches 5145 run function incendium:inferno/boss/blaze_rod/events/summon_line {distance:-40}
execute if score @s in.mob_tick matches 5150 run function incendium:inferno/boss/blaze_rod/events/summon_line {distance:-32}
execute if score @s in.mob_tick matches 5155 run function incendium:inferno/boss/blaze_rod/events/summon_line {distance:-24}
execute if score @s in.mob_tick matches 5160 run function incendium:inferno/boss/blaze_rod/events/summon_line {distance:-16}
execute if score @s in.mob_tick matches 5160 run function incendium:inferno/boss/blaze_rod/events/summon_line {distance:-8}
execute if score @s in.mob_tick matches 5060 run function incendium:inferno/boss/blaze_rod/events/summon_at_shields {distance:-16}

#circle summon
execute if score @s in.mob_tick matches 5240 run function incendium:inferno/boss/blaze_rod/events/summon_circle {distance:-24}
execute if score @s in.mob_tick matches 5245 run function incendium:inferno/boss/blaze_rod/events/summon_circle {distance:-32}
execute if score @s in.mob_tick matches 5250 run function incendium:inferno/boss/blaze_rod/events/summon_circle {distance:-40}
execute if score @s in.mob_tick matches 5255 run function incendium:inferno/boss/blaze_rod/events/summon_circle {distance:-52}





#ending roar
execute if score @s in.mob_tick matches 5340 run playsound minecraft:entity.ender_dragon.growl hostile @a[distance=..64] ~ ~ ~ 3 2 0
execute if score @s in.mob_tick matches 5340..5342 run particle flame ~ ~1 ~ 0 0 0 .2 30 force @a[distance=..64]
execute if score @s in.mob_tick matches 5340..5342 run particle flame ~ ~1 ~ 0 0 0 .4 30 force @a[distance=..64]

execute if score @s in.mob_tick matches 5370.. run function incendium:inferno/boss/blaze_rod/events/end