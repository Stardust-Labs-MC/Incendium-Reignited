
# end shot by damaging all taged player from shot and kill arrow
data modify storage incendium:temp temp.owner set from entity @s data.owner
execute if entity @s[tag=in.glowing] as @e[type=!#incendium:other,tag=in.hit_tag] at @s run effect give @s glowing 10 0 true
execute as @e[type=!#incendium:other,tag=in.hit_tag] at @s run function incendium:item/ragnarok/shot/hit_entity with storage incendium:temp temp
kill @s[type=#arrows]
