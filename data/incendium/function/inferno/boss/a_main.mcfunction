
#> from: incendium:inferno/if_inferno_exists

# get out the boat Inferno you don't belong there
execute if predicate incendium:tick/10 if predicate incendium:vehicle/has_vehicle run function incendium:entity/boat_slayer

#bossbar and health stuff
$bossbar set incendium:inferno_$(bossbar) players @a[distance=..32]


execute if score @s in.inferno_health > #1024 in.constants run function incendium:inferno/boss/get_true_health
execute unless score @s in.inferno_health > #1024 in.constants store result score @s in.inferno_health run data get entity @s Health
$execute store result bossbar incendium:inferno_$(bossbar) value run scoreboard players get @s in.inferno_health
$execute if score @s in.mob_tick matches 80000..80360 run bossbar set incendium:inferno_$(bossbar) value 0
#calculate percent of health left
execute store result score @s in.mob_health_percent run scoreboard players get @s in.inferno_health
scoreboard players operation @s in.mob_health_percent *= #1000 in.constants
scoreboard players operation @s in.mob_health_percent /= @s in.inferno_max_health

#visuals
execute if predicate incendium:tick/4 run particle lava ~ ~0.1 ~ .1 .2 .1 0.2 1 force @a[distance=..32]


#exist time
execute if predicate incendium:tick/20 run scoreboard players add @s in.mob_exist_time 1

### BOSS ATTACK EVENTS

#controls events for inferno
# attacks/phases
execute if score @s[tag=!in.inferno_NoAI] in.mob_phase_tick matches 0.. run function incendium:inferno/boss/a_main_boss_events with entity @s data

    #phase tick
    scoreboard players add @s in.mob_phase_tick 1
   

##############################

# lose animation
execute if entity @s[tag=in.inferno_lose] run function incendium:inferno/boss/lose/events


 
# refresh portal immunity
data modify entity @s[predicate=incendium:tick/40] PortalCooldown set value 999999999

# refresh pivot unfreeze
execute if predicate incendium:tick/40 run tag @s remove in.pivot_freeze

# stuck abover head check
execute if predicate incendium:tick/20 positioned ~ ~3 ~ unless block ~ ~ ~ #incendium:inferno_immune run fill ~ ~ ~ ~ ~ ~ air destroy


#helmet, shields, pivots, rotation and teleports
$execute unless entity @s[tag=in.pivot_freeze] as @n[type=marker,tag=in.pivot,tag=in.checked,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] at @s run rotate @s ~4 ~


$tp @e[type=#incendium:inferno_entity,type=!marker,tag=in.inferno_attached,tag=in.checked,tag=!in.hovering_inferno,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] @s

#helmet

    #helmet is weird for some reason
    $execute at @s positioned ~ ~0.1 ~ rotated as @s run tp @n[type=armor_stand,tag=in.inferno_helmet,tag=in.checked,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] ~ ~ ~ facing ^ ^ ^1.2

$execute as @e[type=#incendium:inferno_entity,tag=in.shield,tag=in.checked,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),distance=..32,limit=4] at @s rotated as @n[type=marker,tag=in.pivot,tag=in.checked,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] run function incendium:inferno/shields/rotate
