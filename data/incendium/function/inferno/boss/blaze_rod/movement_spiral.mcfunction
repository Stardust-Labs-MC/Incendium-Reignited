
execute if score @s in.mob_tick matches ..-10 at @s facing entity @n[type=blaze,tag=in.hovering_inferno] feet run tp @s ^ ^ ^ ~ ~

execute if score @s in.mob_tick matches ..-30 at @s facing entity @n[type=blaze,tag=in.hovering_inferno] feet rotated ~ -5 run tp @s ^ ^ ^-.5
execute if score @s in.mob_tick matches -29..-1 at @s facing entity @n[type=blaze,tag=in.hovering_inferno] feet rotated ~ -5 run tp @s ^ ^ ^-.25
execute if score @s in.mob_tick matches 0..10 at @s facing entity @n[type=blaze,tag=in.hovering_inferno] feet rotated ~ -5 run tp @s ^ ^ ^-.15


execute if score @s in.mob_tick matches ..10 at @s run tp @s ^ ^ ^ ~ ~-5