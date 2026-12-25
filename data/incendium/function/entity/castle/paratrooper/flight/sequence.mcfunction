#> from: incendium:entity/castle/paratrooper/a_main

scoreboard players add @s in.mob_tick 1
execute on target run tag @s[distance=..80] add in.temp_target


execute if score @s in.mob_tick matches 1 if predicate incendium:is/on_ground run playsound block.dripstone_block.place hostile @a[distance=..32] ~ ~ ~ 1 1.2
execute if score @s in.mob_tick matches 1 if predicate incendium:is/on_ground run data modify entity @s Motion[1] set value 0.6d


execute if score @s in.mob_tick matches 10 run data modify entity @s FallFlying set value 1b

###########


#firework boost initiate
execute if score @s in.mob_tick matches 15 run function incendium:entity/castle/paratrooper/flight/firework_boost_init
#face target
execute if score @s[tag=in.piglin_has_target] in.mob_tick matches 15.. if predicate incendium:tick/4 run rotate @s facing entity @n[tag=in.temp_target,distance=..80]
execute if score @s[tag=!in.piglin_has_target] in.mob_tick matches 15.. if predicate incendium:tick/4 run function incendium:entity/castle/paratrooper/face_home with entity @s data



#firework boost effect
execute rotated ~ ~ if score @s in.mob_tick matches 15..30 if predicate incendium:tick/2 run particle firework ~ ~ ~ 0 0 0 0 1 normal @a[distance=..128]



#shoot firework at player
execute if predicate incendium:tick/4 if predicate incendium:chance/3_percent if score @s in.mob_tick matches 40.. if entity @n[tag=in.temp_target,distance=..20] facing entity @n[tag=in.temp_target,distance=..80] feet run function incendium:entity/castle/paratrooper/flight/firework_shoot


#found ya below me!
#dive when player is below
execute if score @s in.mob_tick matches 30.. if predicate incendium:tick/20 positioned ~ ~-14 ~ if entity @n[tag=in.temp_target,distance=..24,predicate=!incendium:is/fall_flying] run scoreboard players set @s in.mob_tick 200


### END sequence

#if lands on ground, end
execute if predicate incendium:is/on_ground if score @s in.mob_tick matches 50..200 run function incendium:entity/castle/paratrooper/flight/sequence_end

#if no player found/no target, end
#execute if score @s[tag=!in.piglin_has_target] in.mob_tick matches 50..200 run function incendium:entity/castle/paratrooper/flight/sequence_end


#use another firework if still not on ground
execute if predicate incendium:tick/5 if predicate incendium:chance/4_percent if score @s in.mob_tick matches 80.. run scoreboard players set @s in.mob_tick 14
execute unless entity @n[type=!#incendium:other,tag=in.temp_target,distance=..12] if score @s in.mob_tick matches 140 run scoreboard players set @s in.mob_tick 14

execute if predicate incendium:tick/2 run tag @s remove in.paratrooper_player_above
execute if predicate incendium:tick/2 positioned ~-14 ~10 ~-14 if entity @n[tag=in.temp_target,distance=..48,dy=20,dz=28,dx=28] run tag @s add in.paratrooper_player_above

execute if score @s in.mob_tick matches 199 run scoreboard players set @s in.mob_tick 100


execute on target run tag @s[distance=..80] remove in.temp_target
