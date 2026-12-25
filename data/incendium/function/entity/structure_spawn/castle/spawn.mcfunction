# spawn the custom castle mobs at the marker
execute if entity @s[tag=in.spawn_castle_alchemist] run function incendium:admin/summon/castle/alchemist
execute if entity @s[tag=in.spawn_castle_archer] run function incendium:admin/summon/castle/archer
execute if entity @s[tag=in.spawn_castle_blacksmith] run function incendium:admin/summon/castle/blacksmith
execute if entity @s[tag=in.spawn_castle_knight] run function incendium:admin/summon/castle/knight
execute if entity @s[tag=in.spawn_castle_knight_elite] run function incendium:admin/summon/castle/knight_elite
execute if entity @s[tag=in.spawn_castle_knight_captain] run function incendium:admin/summon/castle/knight_captain
execute if entity @s[tag=in.spawn_castle_paratrooper] run function incendium:admin/summon/castle/paratrooper
execute if entity @s[tag=in.spawn_castle_pyromancer] run function incendium:admin/summon/castle/pyro
execute if entity @s[tag=in.spawn_castle_scout] run function incendium:admin/summon/castle/scout

kill @s[type=marker]

