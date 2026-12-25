
$scoreboard players set @s in.mob_event_count $(distance)


tag @s add in.inferno_blaze_rod_modified

execute rotated as @e[distance=..6,type=item_display,tag=in.shield,limit=4,sort=nearest] positioned ^ ^ ^.1 positioned ~ ~.5 ~ run function incendium:inferno/boss/blaze_rod/summon with entity @s data

tag @s remove in.inferno_blaze_rod_modified






scoreboard players set @s in.mob_event_count 0

function incendium:inferno/boss/blaze_rod/summon_sound