#> from: incendium:inferno/boss/summon_mobs/begin, incendium:inferno/boss/phase/mobs

scoreboard players add @s in.mob_tick 1

execute if score @s in.mob_tick matches 4011 run function incendium:inferno/boss/dash/begin_dash_to_pivot with entity @s data


execute if score @s in.mob_tick matches 4031 run function incendium:inferno/boss/summon_mobs/summon_spirits with entity @s data

    # # if its phase 2... +BLAZE //nah
    # execute if entity @s[tag=in.hovering_inferno_health_50] if score @s in.mob_tick matches 4031 run function incendium:inferno/boss/summon_mobs/summon_blaze with entity @s data

execute if score @s in.mob_tick matches 4071 run function incendium:inferno/boss/summon_mobs/summon_spirits with entity @s data

execute if score @s in.mob_tick matches 4111 run function incendium:inferno/boss/summon_mobs/summon_spirits with entity @s data
execute if score @s in.mob_tick matches 4111 run function incendium:inferno/boss/summon_mobs/summon_blaze with entity @s data



execute if score @s in.mob_tick matches 4121 run tag @s remove in.hovering_inferno_disables_dash
execute if score @s in.mob_tick matches 4121 run tag @s remove in.hovering_inferno_in_attack
execute if score @s in.mob_tick matches 4121 run scoreboard players set @s in.mob_tick 41