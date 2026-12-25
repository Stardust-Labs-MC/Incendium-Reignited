advancement revoke @s only incendium:technical/hurt_by_inferno_shulker_bullet
effect clear @s levitation
function incendium:inferno/boss/shulker/entity/player_hurt_stunned
playsound entity.blaze.death player @a[distance=..32] ~ ~ ~ 1 2
scoreboard players set @s in.inferno_stunned 0




function incendium:inferno/boss/damage_math {current_attack_damage:10}
function incendium:inferno/boss/damage_ignore_cooldown with storage incendium:temp temp
