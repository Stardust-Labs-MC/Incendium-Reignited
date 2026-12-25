# main effect
function incendium:item/scouts_battle_helm/update



# particles
execute if predicate incendium:is/normal if score $speed in.dummy matches 10..16 if predicate incendium:chance/50_percent run particle minecraft:flame ~ ~0.1 ~ 0.05 0.05 0.05 0.1 2 normal @a[distance=..128]
execute if predicate incendium:is/normal if score $speed in.dummy matches 17.. run particle minecraft:flame ~ ~0.1 ~ 0.05 0.05 0.05 0.1 2 normal @a[distance=..128]

