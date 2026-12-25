
execute unless block ~ ~ ~ vault run return run kill @s[type=marker]

execute if block ~ ~ ~ vault[vault_state=ejecting] run particle trial_spawner_detection ~ ~.5 ~ .3 0 .3 .01 20 normal @a[distance=..16]


# updates the key based on loot table cause hardcoding sucks
execute positioned ~ ~2.572986 ~ run loot spawn ~ ~ ~ loot incendium:item/tool/infernal_key
execute positioned ~ ~2.572986 ~ run data modify block ~ ~-2.572986 ~ config.key_item set from entity @n[type=item,distance=..2] Item
execute positioned ~ ~2.572986 ~ run kill @n[distance=..0.0001,type=item]


execute if entity @s[tag=in.vault_firestorm] run function incendium:entity/vault_checker/firestorm

execute if entity @s[tag=in.vault_trailblazer] run function incendium:entity/vault_checker/trailblazer

execute if entity @s[tag=in.vault_prismatica] run function incendium:entity/vault_checker/prismatica

execute if entity @s[tag=in.vault_infernal_wings] run function incendium:entity/vault_checker/infernal_wings



particle small_flame ~0.45 ~0.55 ~0.45 0 0 0 0 3 normal @a[distance=..128]
particle small_flame ~0.45 ~0.55 ~-0.45 0 0 0 0 3 normal @a[distance=..128]
particle small_flame ~-0.45 ~0.55 ~0.45 0 0 0 0 3 normal @a[distance=..128]
particle small_flame ~-0.45 ~0.55 ~-0.45 0 0 0 0 3 normal @a[distance=..128]
