# from: ./shot/cluster_bomb

# explosion fail if not in air
execute at @s unless block ~ ~ ~ #air run return run kill @s[type=marker,tag=in.cluster_bomb]



# damage nearby entites using a macro to assign the damage owner, and if the orgin arrow was spectral then cause glowing
execute as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,distance=..2] at @s run function incendium:item/holy_wrath/cluster/explode_effects with entity @s data
execute if entity @s[tag=in.glowing] as @e[type=!#incendium:other,distance=..2,predicate=!incendium:player/creative_spectator] run effect give @s glowing 10 0 true

# prismatica synergy: trigger the prismatica swords on explosion
$execute if predicate incendium:chance/15_percent at @n[type=!#incendium:other,tag=in.$(owner_seg1)$(owner_seg2)$(owner_seg3)$(owner_seg4),distance=..30,scores={in.prismatic=5..}] run function incendium:item/holy_wrath/prismatica_trigger


# pick one of 4 random firework color and assign them to the shot owner
execute store result score @s in.random run random value 1..4
execute if score @s in.random matches 1 run summon minecraft:firework_rocket ~ ~0.2 ~ {Silent:1b,Motion:[0.0,0.0,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:'burst',has_twinkle:false,has_trail:false,colors:[16777175]}]}}},Tags:["in.cluster_firework"]}
execute if score @s in.random matches 2 run summon minecraft:firework_rocket ~ ~0.2 ~ {Silent:1b,Motion:[0.0,0.0,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:'burst',has_twinkle:false,has_trail:false,colors:[16316577]}]}}},Tags:["in.cluster_firework"]}
execute if score @s in.random matches 3 run summon minecraft:firework_rocket ~ ~0.2 ~ {Silent:1b,Motion:[0.0,0.0,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:'burst',has_twinkle:false,has_trail:false,colors:[15921716]}]}}},Tags:["in.cluster_firework"]}
execute if score @s in.random matches 4 run summon minecraft:firework_rocket ~ ~0.2 ~ {Silent:1b,Motion:[0.0,0.0,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:'burst',has_twinkle:false,has_trail:false,colors:[16777068]}]}}},Tags:["in.cluster_firework"]}
data modify entity @n[type=firework_rocket,distance=..3,tag=in.cluster_firework] Owner set from entity @s data.owner

# goodbye marker
kill @s[type=marker,tag=in.cluster_bomb]

# audio visuals
particle minecraft:flame ~ ~0.3 ~ 0 0 0 0.15 30 normal @a[distance=..128]
particle minecraft:flame ~ ~0.3 ~ 0.1 01 01 0 30 normal @a[distance=..128]
particle minecraft:wax_off ~ ~0.3 ~ 0 0 0 30 65 normal @a[distance=..128]
particle minecraft:trial_spawner_detection ~ ~0.3 ~ 0 0 0 0.3 65 normal @a[distance=..128]
particle minecraft:explosion ~ ~0.3 ~ 0.1 0.1 0.1 1 2 normal @a[distance=..128]
playsound minecraft:item.trident.thunder player @a[distance=..25] ~ ~ ~ 0.5 1.7
playsound minecraft:entity.firework_rocket.twinkle_far player @a[distance=..25] ~ ~ ~ 0.7 1.05


