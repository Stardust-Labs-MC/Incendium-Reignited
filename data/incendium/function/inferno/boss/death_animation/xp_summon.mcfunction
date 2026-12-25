
################################



$execute store result storage incendium:temp temp.inferno.star.temp_posx double 0.1 run random value -$(size)..$(size)
$execute store result storage incendium:temp temp.inferno.star.temp_posz double 0.1 run random value -$(size)..$(size)
execute store result storage incendium:temp temp.inferno.star.temp_posy double 0.1 run random value 0..20

function incendium:inferno/boss/death_animation/xp_summon_macro with storage incendium:temp temp.inferno.star

scoreboard players remove @s[type=blaze] in.mob_event_count 1


