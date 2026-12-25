#> from: incendium:inferno/boss/a_main_boss_events, incendium:inferno/boss/ground_strike/begin

scoreboard players add @s in.mob_tick 1



#spiral particles

    #on the way down
    $execute if score @s in.mob_tick matches 3018.. at @e[distance=..3,type=item_display,tag=in.shield,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),limit=4] rotated 0 -90 positioned ~ ~3 ~ run particle flame ~ ~ ~ ^ ^ ^100000000000000 .000000000000002 0 force @a[distance=..64]

    #on the way up
    $execute if score @s in.mob_tick matches 3000..3008 at @e[distance=..3,type=item_display,tag=in.shield,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4),limit=4] rotated 0 90 positioned ~ ~3 ~ run particle flame ~ ~ ~ ^ ^ ^100000000000000 .000000000000004 0 force @a[distance=..64]

# until reaching ground
execute if score @s[tag=in.hovering_inferno_in_attack] in.mob_tick matches 3022 if block ~ ~-1 ~ #incendium:permeable align y run scoreboard players remove @s in.mob_tick 1

    #hit ground (IMPACT)
    execute if score @s[tag=in.hovering_inferno_in_attack] in.mob_tick matches 3022 align y run function incendium:inferno/boss/ground_strike/impact

execute if score @s in.mob_tick matches 3001..3005 run tp @s ~ ~.6 ~
execute if score @s in.mob_tick matches 3006..3010 run tp @s ~ ~.3 ~

execute if score @s in.mob_tick matches 3016..3020 run tp @s ~ ~-.5 ~
execute if score @s in.mob_tick matches 3021.. if block ~ ~-1 ~ #incendium:permeable run tp @s ~ ~-1 ~
execute if score @s in.mob_tick matches 3021.. at @s if block ~ ~-.5 ~ #incendium:permeable run tp @s ~ ~-.5 ~


execute if score @s in.mob_tick matches 3024 align y run data modify entity @s Motion[1] set value -2
execute if score @s in.mob_tick matches 3024 align y run scoreboard players set @s in.mob_tick 41


