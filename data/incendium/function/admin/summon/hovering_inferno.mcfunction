
# summon the damn thing
execute if entity @n[type=marker,tag=in.altar,distance=..32] at @n[type=marker,tag=in.altar,distance=..32] positioned ~ ~-1 ~ run summon blaze ~ ~ ~ {attributes:[{base: 1.2d, id: "minecraft:scale"}],Tags: ["in.inferno_attached","in.hovering_inferno_in_attack","in.hovering_inferno"]}
execute unless entity @n[type=marker,tag=in.altar,distance=..32] run summon blaze ~ ~ ~ {attributes:[{base: 1.2d, id: "minecraft:scale"}],Tags: ["in.inferno_attached","in.hovering_inferno_in_attack","in.hovering_inferno"]}

execute store result storage incendium:temp temp.inferno_base_health double 1 run scoreboard players get %inferno_max_health in.config
execute store result storage incendium:temp temp.inferno_attack double 1 run scoreboard players get %inferno_damage_scale in.config
execute store result storage incendium:temp temp.inferno_bonus_health double 1 run scoreboard players get %inferno_player_bonus_health in.config
execute store result storage incendium:temp temp.inferno_bonus_drops double 1 run scoreboard players get %inferno_player_bonus_drops in.config

scoreboard players set $player_count in.config 0
execute at @n[type=blaze,tag=in.hovering_inferno,tag=!in.checked] as @a[distance=..25,predicate=!incendium:player/creative_spectator] run scoreboard players add $player_count in.config 1
execute store result storage incendium:temp temp.player_count double 1 run scoreboard players get $player_count in.config
execute store result storage incendium:temp temp.inferno_health double 1 run compute default float incendium:inferno_health


execute as @n[type=blaze,tag=in.hovering_inferno,tag=!in.checked] at @s run function incendium:inferno/boss/init with storage incendium:temp temp

