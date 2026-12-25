tag @s add in.checked
team join in.noname

$data modify entity @s data.inferno_health set value $(inferno_health)
$data modify entity @s data.inferno_attack set value $(inferno_attack)
$data modify entity @s data.player_count set value $(player_count)
$scoreboard players set @s in.inferno_max_health $(inferno_health)
$scoreboard players set @s in.inferno_health $(inferno_health)

data modify entity @s CustomName set value {"translate":"incendium.entity.hovering_inferno","fallback":"Hovering Inferno"}
data modify entity @s equipment set value {mainhand:{id:"totem_of_undying",count:1b},feet:{id:clock,count:1,components:{enchantments:{"incendium:technical/entity/hovering_inferno":1}}}}
data modify entity @s drop_chances set value {feet:0.0,legs:0.0,chest:0.0,head:0.0,mainhand:0.0,offhand:0.0,body:0.0}
$attribute @s max_health base set $(inferno_health)
attribute @s knockback_resistance base set 0.6
attribute @s attack_knockback base set 20
attribute @s armor_toughness base set 12
attribute @s gravity base set 0.06
attribute @s movement_speed base set 0.3
attribute @s attack_damage base set 18
data modify entity @s PortalCooldown set value 999999999
$data modify entity @s Health set value $(inferno_health)
data modify entity @s CanPickUpLoot set value false
data modify entity @s PersistenceRequired set value true
data remove entity @s LootTable

scoreboard players add @s in.mob_phase_tick 0

# create a custom tag made from Inferno's UUID to asign to it and all it's moving parts
function incendium:entity/uuid_tag/start
data modify entity @s data.uuid_seg1 set from entity @s UUID[0]
data modify entity @s data.uuid_seg2 set from entity @s UUID[1]
data modify entity @s data.uuid_seg3 set from entity @s UUID[2]
data modify entity @s data.uuid_seg4 set from entity @s UUID[3]

# create the bossbar based on how many active inferno there are in one place
function incendium:inferno/create_bossbar

# summon all of inferno's moving parts and technical entities
function incendium:inferno/boss/summon_attached

# int all of inferno's moving parts and technical entities
execute as @e[type=#incendium:inferno_armor,tag=in.inferno_attached,tag=!in.checked,distance=..16] run function incendium:inferno/boss/init_attached
