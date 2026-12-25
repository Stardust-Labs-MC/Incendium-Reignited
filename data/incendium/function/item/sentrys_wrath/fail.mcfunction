# from: ./shot_wrong    explodes on user
# @s: player

playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 1 2
summon minecraft:firework_rocket ~ ~0.1 ~ {Silent:1b,Motion:[0.0,0.0,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:'large_ball',has_twinkle:false,has_trail:false,colors:[65535]},{shape:'large_ball',has_twinkle:false,has_trail:false,colors:[51455]},{shape:'large_ball',has_twinkle:false,has_trail:false,colors:[38655]},{shape:'large_ball',has_twinkle:false,has_trail:false,colors:[25855]},{shape:'large_ball',has_twinkle:false,has_trail:false,colors:[13055]},{shape:'large_ball',has_twinkle:false,has_trail:false,colors:[255]}]}}},Tags:["in.sentrys_wrath_firework"]}
data modify entity @n[tag=in.sentrys_wrath_firework,distance=..5,type=firework_rocket] Owner set from entity @s UUID
