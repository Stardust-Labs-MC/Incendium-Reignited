# Load


#> This will init all objs and related scores
scoreboard objectives add in.dummy dummy
scoreboard objectives add in.constants dummy
scoreboard objectives add in.gametime dummy
scoreboard objectives add in.x dummy
scoreboard objectives add in.y dummy
scoreboard objectives add in.z dummy
scoreboard objectives add in.long_num dummy
scoreboard objectives add in.short_num dummy
scoreboard objectives add in.divide dummy
scoreboard objectives add in.config dummy
scoreboard objectives add in.rotation dummy
scoreboard objectives add in.storage dummy
scoreboard objectives add in.lifetime dummy
scoreboard objectives add in.health health
scoreboard objectives add in.mob_health dummy
scoreboard objectives add in.max_health dummy
scoreboard objectives add in.idle dummy
scoreboard objectives add in.shielding dummy


#> Constants
scoreboard players set #100000000 in.constants 100000000
scoreboard players set #4142135 in.constants 4142135
scoreboard players set #1024 in.constants 1024
scoreboard players set #1000 in.constants 1000
scoreboard players set #250 in.constants 250
scoreboard players set #100 in.constants 100
scoreboard players set #75 in.constants 75
scoreboard players set #60 in.constants 60
scoreboard players set #50 in.constants 50
scoreboard players set #40 in.constants 40
scoreboard players set #30 in.constants 30
scoreboard players set #25 in.constants 25
scoreboard players set #20 in.constants 20
scoreboard players set #15 in.constants 15
scoreboard players set #10 in.constants 10
scoreboard players set #8 in.constants 8
scoreboard players set #7 in.constants 6
scoreboard players set #6 in.constants 6
scoreboard players set #5 in.constants 5
scoreboard players set #4 in.constants 4
scoreboard players set #3 in.constants 3
scoreboard players set #2 in.constants 2
scoreboard players set #1 in.constants 1
scoreboard players set #0 in.constants 0
scoreboard players set #-1 in.constants -1


execute unless score %gametime in.gametime matches -2147483648..2147483647 run scoreboard players set %gametime in.gametime -2147483648

# mob events
scoreboard objectives add in.mob_tick dummy
scoreboard objectives add in.mob_tick2 dummy

# home pos
scoreboard objectives add in.xhome dummy
scoreboard objectives add in.yhome dummy
scoreboard objectives add in.zhome dummy
scoreboard objectives add in.radius_home dummy

# spells and tools
scoreboard objectives add in.aec_rotation dummy
scoreboard objectives add in.laser_time dummy
scoreboard objectives add in.fire_laser dummy
scoreboard objectives add in.spell dummy
scoreboard objectives add in.spell_cd dummy
scoreboard objectives add in.item_cd dummy
scoreboard objectives add in.shield_cd dummy
scoreboard objectives add in.melee_cd dummy
scoreboard objectives add in.skill_use dummy
scoreboard objectives add in.soundtoggle dummy
scoreboard objectives add in.shielding dummy
scoreboard objectives add in.prismatic dummy


# random
scoreboard objectives add in.random dummy
scoreboard objectives add in.rid dummy
scoreboard objectives add in.temprid dummy

# spites echo
scoreboard objectives add in.souls dummy

# ragnarok
scoreboard objectives add in.ragnarok dummy

# firestorm
scoreboard objectives add in.shots dummy

# scarlet rapier
scoreboard objectives add in.scarlet_rapier dummy

# trailblazer
scoreboard objectives add in.trailblazer dummy
scoreboard objectives add in.trailblazer_damage dummy

# scouts battle helmet
scoreboard objectives add in.scouts_helmet dummy

# Permafrost Pike
scoreboard objectives add in.chilling_cd dummy

# Daybreaker
scoreboard objectives add in.db_combo dummy

# trigger score
scoreboard objectives add in.admin_trigger trigger

# castle
scoreboard objectives add in.timer dummy
scoreboard objectives add in.damage dummy
scoreboard objectives add in.unbreaking dummy
scoreboard objectives add in.castle_piglins_total dummy
scoreboard objectives add in.castle_piglins_left dummy

# INFERNO SCORES
scoreboard objectives add in.mob_health_percent dummy
scoreboard objectives add in.mob_event_count dummy
scoreboard objectives add in.mob_phase_tick dummy
scoreboard objectives add in.mob_exist_time dummy
scoreboard objectives add in.inferno_max_health dummy
scoreboard objectives add in.inferno_health dummy
scoreboard objectives add in.inferno_stunned dummy

# teams
team add in.noname
team modify in.noname nametagVisibility never
team modify in.noname color yellow

team add in.castle
team modify in.castle nametagVisibility never
team modify in.castle color dark_red
team modify in.castle friendlyFire false

team add in.village
team modify in.village nametagVisibility always
team modify in.village color gold
team modify in.village friendlyFire false

team add in.kitchen
team modify in.kitchen nametagVisibility never
team modify in.kitchen color light_purple
team modify in.kitchen friendlyFire false

team add in.sanctum
team modify in.sanctum nametagVisibility never
team modify in.sanctum color aqua
team modify in.sanctum friendlyFire false

team add in.withered
team modify in.withered nametagVisibility never
team modify in.withered color dark_purple
team modify in.withered friendlyFire false

team add in.pipeline
team modify in.pipeline nametagVisibility never
team modify in.pipeline color dark_blue
team modify in.pipeline friendlyFire false

team add in.toxic
team modify in.toxic nametagVisibility never
team modify in.toxic color green
team modify in.toxic friendlyFire false

#>  Also will boot all main loops
schedule function incendium:clock/7s_clean_up 7s replace
schedule function incendium:clock/1s 1s replace
schedule function incendium:clock/tick 1t replace



###########

## CONFIG DEFAULT OPTIONS settings
function incendium:admin/config/config_defaults

###############




