

# fireworks, damage and fire oh my
execute as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,distance=..2.5] unless entity @s[dx=0] at @s run function incendium:item/firestorm/shot/hit_effects with storage incendium:temp temp
execute as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,dx=0] at @s run function incendium:item/firestorm/shot/hit_effects with storage incendium:temp temp

# summon random firework for whimsy
execute store result score @s in.random run random value 1..3
execute if score @s in.random matches 1 run summon minecraft:firework_rocket ~ ~ ~ {Silent:1b,Motion:[0.0,-0.2,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:'burst',has_twinkle:false,has_trail:false,colors:[16725028]}]}}},Tags:["in.firestorm_firework"]}
execute if score @s in.random matches 2 run summon minecraft:firework_rocket ~ ~ ~ {Silent:1b,Motion:[0.0,-0.2,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:'burst',has_twinkle:false,has_trail:false,colors:[16733476]}]}}},Tags:["in.firestorm_firework"]}
execute if score @s in.random matches 3 run summon minecraft:firework_rocket ~ ~ ~ {Silent:1b,Motion:[0.0,-0.2,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:'burst',has_twinkle:false,has_trail:false,colors:[16742692]}]}}},Tags:["in.firestorm_firework"]}
data modify entity @n[tag=in.firestorm_firework,distance=..6,type=firework_rocket] Owner set from storage incendium:temp temp.owner
scoreboard players reset @s in.random



# explosion visuals
particle minecraft:flame ~ ~ ~ 0 0 0 0.15 30 normal @a[distance=..128]
particle minecraft:small_flame ~ ~ ~ 0 0 0 0.15 30 normal @a[distance=..128]

