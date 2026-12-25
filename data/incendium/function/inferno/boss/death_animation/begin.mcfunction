
scoreboard players set @s in.mob_tick 80000
$execute if score @s in.mob_tick matches 80000..80360 run bossbar set incendium:inferno_$(bossbar) value 0

$execute as @e[distance=..3,type=item_display,tag=in.inferno_attached,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] run item replace entity @s container.* with air
$execute as @e[distance=..3,type=armor_stand,tag=in.inferno_attached,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)] run item replace entity @s armor.* with air
effect give @s invisibility 100 1 true
particle soul ~ ~1 ~ .3 .5 .3 .05 30 force @a[distance=..64]


playsound minecraft:entity.iron_golem.death player @a[distance=..64] ~ ~ ~ 1 .7


data modify entity @s NoAI set value 1b
data modify entity @s Invulnerable set value 1b

# by inferno entities

tp @e[distance=..64,tag=in.inferno_entity] ~ -400 ~

tag @s add in.hovering_inferno_disables_dash

tag @s add in.hovering_inferno_in_attack