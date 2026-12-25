#> from: incendium:inferno/boss/quad_laser/variant/lasers_raycast, incendium:inferno/boss/quad_laser/lasers_raycast


particle explosion ~ ~1 ~



execute if data entity @s {HurtTime:0s} run playsound block.fire.extinguish player @a[distance=..32] ~ ~ ~ 1.5 2

execute if block ~ ~ ~ #minecraft:air run setblock ~ ~ ~ fire

function incendium:inferno/boss/damage with storage incendium:temp temp
