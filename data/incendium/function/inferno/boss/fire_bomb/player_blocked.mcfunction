
# little buddy you'll be hurt a bit still (but the shield still protects)

playsound entity.player.hurt player @a[distance=..32] ~ ~ ~ 1 1
playsound block.wooden_door.close player @a[distance=..32] ~ ~ ~ 1 .6
playsound block.wooden_door.close player @a[distance=..32] ~ ~ ~ 1 .9
playsound block.wooden_door.close player @a[distance=..32] ~ ~ ~ 1 .6
playsound block.bamboo_wood.break player @a[distance=..32] ~ ~ ~ 1 .5
playsound block.bamboo_wood.break player @a[distance=..32] ~ ~ ~ 1 1

function incendium:inferno/boss/damage_math {current_attack_damage:5}
function incendium:inferno/boss/damage_ignore_cooldown with storage incendium:temp temp

advancement revoke @s only incendium:technical/blocked_inferno_bomb_damage