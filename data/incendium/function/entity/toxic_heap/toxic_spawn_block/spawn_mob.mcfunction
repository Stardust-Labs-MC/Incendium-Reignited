



execute store result entity @s data.pos.x float 0.5 run random value -32..32
execute store result entity @s data.pos.y float 1 run random value -4..7
execute store result entity @s data.pos.z float 0.5 run random value -32..32

function incendium:entity/toxic_heap/toxic_spawn_block/spawn_mob_macro with entity @s data.pos