execute if entity @s[tag=!in.checked] run function incendium:entity/castle/center_tower/init



# checks if each edge of the castle is loaded, to ensure piglins arent unloaded
execute if entity @n[type=marker,tag=in.castle_edge_1,distance=..81] if entity @n[type=marker,tag=in.castle_edge_2,distance=..81] if entity @n[type=marker,tag=in.castle_edge_3,distance=..81] if entity @n[type=marker,tag=in.castle_edge_4,distance=..81] \
    \
    unless entity @n[distance=..81,type=marker,tag=in.spawn] \
        \
        unless entity @n[distance=..128,tag=in.castle,type=#incendium:piglins] \
            \
            as @a[distance=..128,gamemode=!spectator] run function incendium:entity/castle/center_tower/grant_advancement_1