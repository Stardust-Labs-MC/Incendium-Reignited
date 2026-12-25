


execute unless entity @s[nbt={PersistenceRequired:true}] unless entity @n[tag=in.toxic_slime_marker,distance=..70,type=marker] run function incendium:entity/toxic_heap/toxic_slime/despawn_kill

execute if predicate incendium:chance/6_percent if block ~ ~-1 ~ lava if block ~ ~-2 ~ lava if block ~ ~-3 ~ lava unless entity @s[nbt={PersistenceRequired:true}] unless entity @n[tag=in.toxic_slime_marker,distance=..20,type=marker] run function incendium:entity/toxic_heap/toxic_slime/despawn_kill
