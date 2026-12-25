execute store result storage incendium:temp temp.inferno.star.rot int 1 run random value 1..360
$execute store result storage incendium:temp temp.inferno.star.temp_posx double 0.1 run random value -$(size)..$(size)
$execute store result storage incendium:temp temp.inferno.star.temp_posz double 0.1 run random value -$(size)..$(size)
$execute store result storage incendium:temp temp.inferno.star.temp_posy double 0.1 run random value -40..$(size)

function incendium:inferno/boss/shulker/star/summon_macro with storage incendium:temp temp.inferno.star

$scoreboard players set star_type in.storage $(type)

playsound block.amethyst_cluster.step hostile @a[distance=..32] ~ ~ ~ 2 1