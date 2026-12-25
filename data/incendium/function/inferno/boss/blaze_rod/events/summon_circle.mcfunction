


$scoreboard players set @s in.mob_event_count $(distance)



tag @s add in.inferno_blaze_rod_modified

execute positioned ~ ~.5 ~ rotated ~45 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon with entity @s data
execute positioned ~ ~.5 ~ rotated ~90 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon with entity @s data
execute positioned ~ ~.5 ~ rotated ~135 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon with entity @s data
execute positioned ~ ~.5 ~ rotated ~180 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon with entity @s data
execute positioned ~ ~.5 ~ rotated ~225 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon with entity @s data
execute positioned ~ ~.5 ~ rotated ~270 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon with entity @s data
execute positioned ~ ~.5 ~ rotated ~315 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon with entity @s data
execute positioned ~ ~.5 ~ rotated ~360 ~ positioned ^ ^ ^1 run function incendium:inferno/boss/blaze_rod/summon with entity @s data

tag @s remove in.inferno_blaze_rod_modified



function incendium:inferno/boss/blaze_rod/summon_sound