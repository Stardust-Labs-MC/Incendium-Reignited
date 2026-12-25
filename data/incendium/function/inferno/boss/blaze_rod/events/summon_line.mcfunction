


$scoreboard players set @s in.mob_event_count $(distance)



tag @s add in.inferno_blaze_rod_modified

execute positioned ~ ~.5 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon_type_forward with entity @s data
execute positioned ~ ~.5 ~ rotated ~72 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon_type_forward with entity @s data
execute positioned ~ ~.5 ~ rotated ~144 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon_type_forward with entity @s data
execute positioned ~ ~.5 ~ rotated ~216 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon_type_forward with entity @s data
execute positioned ~ ~.5 ~ rotated ~288 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon_type_forward with entity @s data

tag @s remove in.inferno_blaze_rod_modified



function incendium:inferno/boss/blaze_rod/summon_sound