

particle soul_fire_flame ~ ~1 ~ 0 0 0 .01 1 force @a[distance=..64]
particle soul ~ ~1 ~ .3 .3 .3 .01 1 force @a[distance=..64]

scoreboard players add @s in.mob_tick 1

$execute if score @s in.mob_tick matches 80021..80030 facing entity @n[type=marker,tag=in.pivot,distance=..128,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] feet run tp @s ^ ^ ^.15
$execute if score @s in.mob_tick matches 80031..80099 facing entity @n[type=marker,tag=in.pivot,distance=..128,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] feet run tp @s ^ ^ ^.3

$execute if score @s in.mob_tick matches 80000..80099 if entity @n[type=marker,distance=..0.5,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] run function incendium:inferno/boss/death_animation/center_reached

execute if score @s in.mob_tick matches 80100.. run particle soul ~ ~1 ~ .3 .5 .3 .1 2 force @a[distance=..64]
execute if score @s in.mob_tick matches 80120 run particle soul ~ ~1 ~ .3 .5 .3 .1 40 force @a[distance=..64]
execute if score @s in.mob_tick matches 80120 run playsound entity.phantom.flap player @a[distance=..32] ~ ~ ~ 1 1
execute if score @s in.mob_tick matches 80120 run playsound entity.phantom.flap player @a[distance=..32] ~ ~ ~ 1 2
execute if score @s in.mob_tick matches 80120 run effect clear @s invisibility
$execute if score @s in.mob_tick matches 80120 as @e[type=item_display,distance=..3,tag=in.inferno_attached,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] run data modify entity @s item set value {id:"shield",components:{custom_model_data:{floats:[1450500]},base_color:"white",banner_patterns:[{pattern: 'half_horizontal_bottom', color: 'red'}, {pattern: 'rhombus', color: 'red'}, {pattern: 'small_stripes', color: 'yellow'}, {pattern: 'small_stripes', color: 'yellow'}, {pattern: 'half_horizontal', color: 'red'}, {pattern: 'cross', color: 'red'}, {pattern: 'skull', color: 'red'}, {pattern: 'skull', color: 'yellow'}, {pattern: "gradient", color: 'red'}, {pattern: 'skull', color: 'yellow'}, {pattern: 'gradient_up', color: 'red'}]}}
$execute if score @s in.mob_tick matches 80120 run item replace entity @n[type=armor_stand,distance=..3,tag=in.inferno_attached,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] armor.head with netherite_helmet

####

execute if score @s in.mob_tick matches 80140 run function incendium:inferno/boss/death_animation/begin_xp_sequence
###

execute if predicate incendium:tick/5 if score @s in.mob_tick matches 80200.. positioned ~ ~4 ~ unless score @s in.mob_event_count matches 0 run function incendium:inferno/boss/death_animation/xp_summon {size:100}

execute if score @s in.mob_tick matches 80200.. run tp @s ~ ~.0225 ~

execute if score @s in.mob_tick matches 80200.. run particle minecraft:large_smoke ~ ~1 ~ 1 1 1 .2 1 force @a[distance=..64]
execute if score @s in.mob_tick matches 80200.. run particle minecraft:trial_spawner_detection_ominous ~ ~1 ~ 1 1 1 0 1 force @a[distance=..64]


execute if score @s in.mob_tick matches 80300.. run particle minecraft:trial_spawner_detection_ominous ~ ~1 ~ 0 0 0 .1 10 force @a[distance=..64]
execute if score @s in.mob_tick matches 80350.. run particle minecraft:soul ~ ~1 ~ 0 0 0 .1 20 force @a[distance=..64]

execute if score @s in.mob_tick matches 80360.. run function incendium:inferno/boss/death_animation/death with entity @s data