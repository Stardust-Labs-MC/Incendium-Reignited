


effect give @s resistance 2 4 true

execute positioned ~ ~-2 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~4 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~3 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~4 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~5 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~6 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~7 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~8 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~9 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~10 ~ run function incendium:inferno/boss/shulker/summon


execute positioned ~ ~4 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~4 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~4 ~ run function incendium:inferno/boss/shulker/summon

execute positioned ~ ~4 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~4 ~ run function incendium:inferno/boss/shulker/summon
execute positioned ~ ~4 ~ run function incendium:inferno/boss/shulker/summon



particle explosion_emitter ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]

particle end_rod ~ ~1 ~ .5 .5 .5 0.5 50 force @a[distance=..64]

particle trial_spawner_detection_ominous ~ ~1 ~ 0 0 0 0.2 100 normal @a[distance=..64]

# summon stars
function incendium:inferno/boss/shulker/star/summon {type:2,size:20}
function incendium:inferno/boss/shulker/star/summon {type:2,size:20}
function incendium:inferno/boss/shulker/star/summon {type:2,size:20}
function incendium:inferno/boss/shulker/star/summon {type:2,size:20}
function incendium:inferno/boss/shulker/star/summon {type:2,size:20}
function incendium:inferno/boss/shulker/star/summon {type:2,size:20}

effect give @s[type=blaze] invisibility 3 0 true


data remove storage incendium:temp temp.inferno


playsound block.respawn_anchor.set_spawn block @a[distance=..64] ~ ~ ~ 2 1