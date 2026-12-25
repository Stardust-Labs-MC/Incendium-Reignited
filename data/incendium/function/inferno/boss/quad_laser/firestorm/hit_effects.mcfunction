# firestorm macro

function incendium:inferno/boss/damage_math {current_attack_damage:16}
execute as @s[distance=..4,type=!#incendium:other,predicate=!incendium:player/creative_spectator,tag=!in.hovering_inferno] run function incendium:inferno/boss/damage with storage incendium:temp temp

data merge entity @s {Fire:50} 