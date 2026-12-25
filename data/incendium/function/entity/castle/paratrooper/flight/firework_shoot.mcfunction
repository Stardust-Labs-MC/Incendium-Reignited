

data modify storage incendium:temp temp.owner set from entity @s UUID

summon firework_rocket ^ ^ ^1 {Tags:["in.castle_firework_init"],ShotAtAngle:1b,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"small_ball",colors:[I;16730632,16711680]},{shape:"small_ball",colors:[I;16741657,16752916]}]}}},LifeTime:16s}

execute positioned ^ ^ ^1 as @n[tag=in.castle_firework_init,tag=!in.checked,distance=..3,type=firework_rocket] at @s run function incendium:entity/castle/paratrooper/flight/firework_shoot_init

playsound entity.witch.throw hostile @a[distance=..32] ~ ~ ~ 1 1.1

playsound entity.firework_rocket.launch hostile @a[distance=..32] ~ ~ ~ 2 1 0.2