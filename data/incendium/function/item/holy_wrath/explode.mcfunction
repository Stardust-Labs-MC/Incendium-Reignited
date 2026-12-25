# from: ./shot/arrow


# sound and visuals
particle minecraft:flash{color:[1,1,1,0]} ~ ~0.3 ~ 0 0 0 1 1 normal @a[distance=..128]
particle minecraft:flame ~ ~0.3 ~ 0 0 0 0.15 80 normal @a[distance=..128]
particle minecraft:trial_spawner_detection ~ ~0.3 ~ 0 0 0 0.3 80 normal @a[distance=..128]
particle minecraft:explosion ~ ~0.3 ~ 2 0.5 2 1 8 normal @a[distance=..128]
playsound minecraft:item.trident.thunder player @a[distance=..25] ~ ~ ~ 1 1.6

# damage entites in range and grab user from on orgin, and if the arrow was spectral then cause glowing as well
execute on origin run tag @s add in.holy_user
execute as @e[type=!#incendium:other,distance=..3.5,predicate=!incendium:player/creative_spectator] at @s run function incendium:item/holy_wrath/explode_effects
execute if entity @s[type=spectral_arrow] as @e[type=!#incendium:other,distance=..3.5,predicate=!incendium:player/creative_spectator] run effect give @s glowing 10 0 true

# prismatica synergy: trigger the prismatica swords on explosion
execute at @n[type=!#incendium:other,tag=in.holy_user,distance=..30,scores={in.prismatic=5..}] run function incendium:item/holy_wrath/prismatica_trigger

execute on origin run tag @s remove in.holy_user

# summon a firework assigned to the owner
summon minecraft:firework_rocket ~ ~0.4 ~ {Silent:1b,Motion:[0.0,0.0,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:'star',has_twinkle:false,has_trail:false,colors:[16777175]},{shape:'star',has_twinkle:true,has_trail:false,colors:[16777139]}]}}},Tags:["in.holy_wrath_firework"]}
data modify entity @n[type=firework_rocket,distance=..4,tag=in.holy_wrath_firework] Owner set from entity @s Owner


# summon 6 cluster explosions
function incendium:item/holy_wrath/cluster/cluster_bomb_init
function incendium:item/holy_wrath/cluster/cluster_bomb_init
function incendium:item/holy_wrath/cluster/cluster_bomb_init
function incendium:item/holy_wrath/cluster/cluster_bomb_init
function incendium:item/holy_wrath/cluster/cluster_bomb_init
function incendium:item/holy_wrath/cluster/cluster_bomb_init



# goodbye arrow
kill @s[type=#arrows]
