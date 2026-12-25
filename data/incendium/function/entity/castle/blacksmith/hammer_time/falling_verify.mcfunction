



execute if predicate incendium:location/air_beneath unless entity @s[predicate=incendium:vehicle/has_vehicle,predicate=incendium:is/on_ground,predicate=incendium:is/in_water,predicate=incendium:effect/slow_falling] run tag @s add in.hammer_time

scoreboard players set @s[tag=in.hammer_time] in.idle 2