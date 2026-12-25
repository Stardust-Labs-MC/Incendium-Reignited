

execute if score @s in.admin_trigger matches 101 run function incendium:admin/trigger/open_summon_menu
execute if score @s in.admin_trigger matches 201 run function incendium:admin/trigger/open_give_menu
execute if score @s in.admin_trigger matches 401 run function incendium:admin/config/quick_set/open_config
execute if score @s in.admin_trigger matches 402 run function incendium:admin/config/open_config

# SUMMON MOBS
    # CASTLE
    execute if score @s in.admin_trigger matches 110 run function incendium:admin/summon/castle/knight
    execute if score @s in.admin_trigger matches 111 run function incendium:admin/summon/castle/knight_elite
    execute if score @s in.admin_trigger matches 112 run function incendium:admin/summon/castle/alchemist
    execute if score @s in.admin_trigger matches 113 run function incendium:admin/summon/castle/archer
    execute if score @s in.admin_trigger matches 114 run function incendium:admin/summon/castle/blacksmith
    execute if score @s in.admin_trigger matches 115 run function incendium:admin/summon/castle/paratrooper
    execute if score @s in.admin_trigger matches 116 run function incendium:admin/summon/castle/pyro
    execute if score @s in.admin_trigger matches 117 run function incendium:admin/summon/castle/scout
    execute if score @s in.admin_trigger matches 118 run function incendium:admin/summon/castle/knight_captain

    # SANCTUM
    execute if score @s in.admin_trigger matches 120 run function incendium:admin/summon/sanctum/apostle
    execute if score @s in.admin_trigger matches 121 run function incendium:admin/summon/sanctum/cultist
    execute if score @s in.admin_trigger matches 122 run function incendium:admin/summon/sanctum/inquisitor
    execute if score @s in.admin_trigger matches 123 run function incendium:admin/summon/sanctum/protector
    execute if score @s in.admin_trigger matches 124 run function incendium:admin/summon/sanctum/ritualist
    execute if score @s in.admin_trigger matches 125 run function incendium:admin/summon/sanctum/ravager
    execute if score @s in.admin_trigger matches 126 run function incendium:admin/summon/sanctum/illusionist
    execute if score @s in.admin_trigger matches 127 run function incendium:admin/summon/sanctum/guardian
    execute if score @s in.admin_trigger matches 128 run function incendium:admin/summon/sanctum/illusionist_ragnarok
    execute if score @s in.admin_trigger matches 129 run function incendium:admin/summon/sanctum/sewer_ghast
    execute if score @s in.admin_trigger matches 130 run function incendium:admin/summon/sanctum/wither_loner

    # REACTOR/TOXIC
    execute if score @s in.admin_trigger matches 131 run function incendium:admin/summon/reactor/worker
    execute if score @s in.admin_trigger matches 132 run function incendium:admin/summon/reactor/director
    execute if score @s in.admin_trigger matches 133 run function incendium:admin/summon/reactor/ghast_sentry
    execute if score @s in.admin_trigger matches 134 run function incendium:admin/summon/toxic_heap/toxic_slime_small
    execute if score @s in.admin_trigger matches 135 run function incendium:admin/summon/toxic_heap/toxic_slime_medium
    execute if score @s in.admin_trigger matches 136 run function incendium:admin/summon/toxic_heap/toxic_slime_large

    # QUARTZ KITCHEN
    execute if score @s in.admin_trigger matches 140 run function incendium:admin/summon/quartz_kitchen/skele_bro
    execute if score @s in.admin_trigger matches 141 run function incendium:admin/summon/quartz_kitchen/torte

    execute if score @s in.admin_trigger matches 142 run function incendium:admin/summon/quartz_kitchen/pyre_ghastling
    execute if score @s in.admin_trigger matches 143 run function incendium:admin/summon/quartz_kitchen/pyre_ghastling_burning

    # PIGLIN VILLAGE
    execute if score @s in.admin_trigger matches 150 run function incendium:admin/summon/village/civilian
    execute if score @s in.admin_trigger matches 151 run function incendium:admin/summon/village/lumberjack
    execute if score @s in.admin_trigger matches 152 run function incendium:admin/summon/village/miner
    execute if score @s in.admin_trigger matches 153 run function incendium:admin/summon/village/brewer
    execute if score @s in.admin_trigger matches 154 run function incendium:admin/summon/village/guard

    # WITHERED
    execute if score @s in.admin_trigger matches 160 run function incendium:admin/summon/withered/warrior
    execute if score @s in.admin_trigger matches 161 run function incendium:admin/summon/withered/scientist
    execute if score @s in.admin_trigger matches 162 run function incendium:admin/summon/withered/guard
    execute if score @s in.admin_trigger matches 163 run function incendium:admin/summon/withered/forger
    
    execute if score @s in.admin_trigger matches 169 run function incendium:admin/summon/warped_wither

    # PIPELINE/MISC
    execute if score @s in.admin_trigger matches 170 run function incendium:admin/summon/pipeline/sentry
    execute if score @s in.admin_trigger matches 171 run function incendium:admin/summon/misc/dune_blaze
    execute if score @s in.admin_trigger matches 172 run function incendium:admin/summon/misc/spirit

    # VOLTAIC PYLON
    execute if score @s in.admin_trigger matches 180 run function incendium:admin/summon/voltaic_pylon/guard
    execute if score @s in.admin_trigger matches 181 run function incendium:admin/summon/voltaic_pylon/ranger
    execute if score @s in.admin_trigger matches 182 run function incendium:admin/summon/voltaic_pylon/breeze

# GIVE ITEMS
 # WEAPONS
    # SWORDS
    execute if score @s in.admin_trigger matches 210 run function incendium:admin/give/greatsword_of_sacrifice
    execute if score @s in.admin_trigger matches 211 run function incendium:admin/give/scarlet_rapier
    execute if score @s in.admin_trigger matches 212 run function incendium:admin/give/warping_witherblade
    execute if score @s in.admin_trigger matches 213 run function incendium:admin/give/daybreaker
    execute if score @s in.admin_trigger matches 214 run function incendium:admin/give/withersbane
    execute if score @s in.admin_trigger matches 215 run function incendium:admin/give/piglin_slayer
    execute if score @s in.admin_trigger matches 216 run function incendium:admin/give/dawnlight_spear
    # OTHER MELEE
    execute if score @s in.admin_trigger matches 220 run function incendium:admin/give/blazing_hatchet
    execute if score @s in.admin_trigger matches 221 run function incendium:admin/give/voltaic_trident
    execute if score @s in.admin_trigger matches 222 run function incendium:admin/give/permafrost_pike
    execute if score @s in.admin_trigger matches 223 run function incendium:admin/give/cake_batter
    # RANGED
    execute if score @s in.admin_trigger matches 230 run function incendium:admin/give/ragnarok
    execute if score @s in.admin_trigger matches 231 run function incendium:admin/give/trailblazer
    execute if score @s in.admin_trigger matches 232 run function incendium:admin/give/firestorm
    execute if score @s in.admin_trigger matches 233 run function incendium:admin/give/holy_wrath
    execute if score @s in.admin_trigger matches 234 run function incendium:admin/give/sentrys_wrath
    execute if score @s in.admin_trigger matches 235 run function incendium:admin/give/multiplex
    execute if score @s in.admin_trigger matches 236 run function incendium:admin/give/spites_echo
    # ARMOR
    execute if score @s in.admin_trigger matches 240 run function incendium:admin/give/scouts_battle_helm
    execute if score @s in.admin_trigger matches 241 run function incendium:admin/give/infernal_wings
    execute if score @s in.admin_trigger matches 242 run function incendium:admin/give/hazmat_helm
    execute if score @s in.admin_trigger matches 243 run function incendium:admin/give/hazmat_chest
    execute if score @s in.admin_trigger matches 244 run function incendium:admin/give/hazmat_legs
    execute if score @s in.admin_trigger matches 245 run function incendium:admin/give/hazmat_boots
    # TOOLS/ITEMS
    execute if score @s in.admin_trigger matches 250 run function incendium:admin/give/hefty_pickaxe
    execute if score @s in.admin_trigger matches 251 run function incendium:admin/give/unstable_powder
    execute if score @s in.admin_trigger matches 252 run function incendium:admin/give/scroll_of_returning
    execute if score @s in.admin_trigger matches 253 run function incendium:admin/give/torch_of_lunacy
    execute if score @s in.admin_trigger matches 254 run function incendium:admin/give/restless_nature
    execute if score @s in.admin_trigger matches 255 run function incendium:admin/give/tattered_infernal_wings
    execute if score @s in.admin_trigger matches 256 run function incendium:admin/give/warren_crest
    execute if score @s in.admin_trigger matches 257 run function incendium:admin/give/charm
    execute if score @s in.admin_trigger matches 258 run function incendium:admin/give/infernal_key
    # SHIELDS
    execute if score @s in.admin_trigger matches 260 run function incendium:admin/give/radiation_shield
    execute if score @s in.admin_trigger matches 261 run function incendium:admin/give/prismatic_shield
    # POTIONS
    execute if score @s in.admin_trigger matches 270 run function incendium:admin/give/potions/elixer_of_undying
    execute if score @s in.admin_trigger matches 271 run function incendium:admin/give/potions/miners_ale
    execute if score @s in.admin_trigger matches 272 run function incendium:admin/give/potions/death_potion
    execute if score @s in.admin_trigger matches 273 run function incendium:admin/give/potions/sus_brew
    execute if score @s in.admin_trigger matches 274 run function incendium:admin/give/potions/eternal_glowing
    # BANNERS
    execute if score @s in.admin_trigger matches 280 run function incendium:admin/give/banners/blade_banner
    execute if score @s in.admin_trigger matches 281 run function incendium:admin/give/banners/omnious_banner
    execute if score @s in.admin_trigger matches 282 run function incendium:admin/give/banners/poppys_pledge
    execute if score @s in.admin_trigger matches 283 run function incendium:admin/give/banners/sanctums_oath

# HOVERING INFERNO
    execute if score @s in.admin_trigger matches 301 run function incendium:admin/trigger/open_inferno_menu





scoreboard players set @s in.admin_trigger 0
scoreboard players enable @s in.admin_trigger