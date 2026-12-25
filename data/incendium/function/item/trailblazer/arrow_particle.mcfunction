# from: function/item/trailblazer/arrow_loop
# @s: arrow

execute if score @s in.laser_time matches 1 run function incendium:item/trailblazer/speed_change
execute if score @s in.laser_time matches 2.. run data modify entity @s NoGravity set value false

# Particle
particle minecraft:flame ~ ~ ~ 0.01 0.01 0.01 0.01 8 force @a[distance=..256]
particle minecraft:wax_on ~ ~ ~ 0.04 0.04 0.04 0.01 1 force @a[distance=..256]
particle minecraft:trial_spawner_detection ~ ~ ~ 0.35 0.35 0.35 0.01 4 force @a[distance=..256]
execute if score @s in.laser_time matches ..13 run particle minecraft:flame ~ ~ ~ 0.1 0.1 0.1 0.5 2 force @a[distance=..256]
execute if score @s in.laser_time matches 14 run summon minecraft:firework_rocket ~ ~0.1 ~ {Silent:1b,Motion:[0.0,0.0,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:"small_ball",has_twinkle:false,has_trail:false,colors:[11743532,15435844]}]}}}}
execute if score @s in.laser_time matches 14 run particle minecraft:flame ~ ~0.2 ~ 0 0 0 0.5 150 force @a[distance=..256]
execute if score @s in.laser_time matches 14..31 run particle minecraft:flame ~ ~ ~ 0.1 0.1 0.1 1 2 force @a[distance=..256]
execute if score @s in.laser_time matches 32 run summon minecraft:firework_rocket ~ ~0.1 ~ {Silent:1b,Motion:[0.0,0.0,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:"small_ball",has_twinkle:false,has_trail:false,colors:[11743532,15435844]}]}}}}
execute if score @s in.laser_time matches 32 run particle minecraft:flame ~ ~0.2 ~ 0 0 0 0.5 200 force @a[distance=..256]
execute if score @s in.laser_time matches 32..49 run particle minecraft:flame ~ ~ ~ 0.1 0.1 0.1 1.5 4 force @a[distance=..256]
execute if score @s in.laser_time matches 50 run summon minecraft:firework_rocket ~ ~0.1 ~ {Silent:1b,Motion:[0.0,0.0,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:"star",has_twinkle:false,has_trail:false,colors:[11743532,15435844]}]}}}}
execute if score @s in.laser_time matches 50 run particle minecraft:flame ~ ~0.2 ~ 0 0 0 0.5 350 force @a[distance=..256]
execute if score @s in.laser_time matches 50.. run particle minecraft:flame ~ ~ ~ 0.1 0.1 0.1 2 7 force @a[distance=..256]

# Increment counter
scoreboard players add @s in.laser_time 1
playsound entity.firework_rocket.launch player @a[distance=..64] ~ ~ ~ 1 0.9

# Loop
schedule function incendium:item/trailblazer/arrow_loop 1t replace
execute if score @s in.laser_time matches 800.. run kill @s[type=spectral_arrow]
