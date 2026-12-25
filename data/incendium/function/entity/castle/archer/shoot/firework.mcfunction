# > action: archer shoots firework

function incendium:entity/castle/archer/unload

# firework manipulation
summon minecraft:firework_rocket ^ ^1.75 ^1 {Tags:["in.castle_firework_init"],Silent:0b,Motion:[0.0,0.0,0.0],ShotAtAngle:1b,LifeTime:40,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:'burst',has_twinkle:false,has_trail:false,colors:[6710886]},{shape:'burst',has_twinkle:false,has_trail:false,colors:[3355443]},{shape:'burst',has_twinkle:false,has_trail:false,colors:[0]},{shape:'burst',has_twinkle:false,has_trail:false,colors:[3355443]},{shape:'burst',has_twinkle:false,has_trail:false,colors:[0]}]}}}}

execute positioned ~ ~1.75 ~ as @n[tag=in.castle_firework_init,tag=!in.checked,distance=..3,type=firework_rocket] at @s run rotate @s facing entity @n[tag=in.valid_player,distance=..100,type=!#incendium:other] eyes

execute positioned ~ ~1.75 ~ as @n[tag=in.castle_firework_init,tag=!in.checked,distance=..3,type=firework_rocket] at @s run function incendium:entity/castle/archer/shoot/firework_init

# audiovisual
playsound minecraft:item.crossbow.shoot hostile @a[distance=..40] ~ ~ ~ 2 0.9 0.05

tag @s remove in.choose_action
