# > loading arrow

# face nearby player
rotate @s facing entity @p[tag=in.valid_player] eyes

# audiovisual
playsound minecraft:item.crossbow.loading_end hostile @a[distance=..30] ~ ~ ~ 2 0.85 0.05
item modify entity @s weapon.mainhand {"type": "minecraft:set_components",components:{charged_projectiles:[{id:"minecraft:firework_rocket",count:1b,components:{fireworks:{flight_duration:1,explosions:[{shape:'burst',has_twinkle:false,has_trail:false,colors:[6710886]},{shape:'burst',has_twinkle:false,has_trail:false,colors:[3355443]},{shape:'burst',has_twinkle:false,has_trail:false,colors:[0]},{shape:'burst',has_twinkle:false,has_trail:false,colors:[3355443]},{shape:'burst',has_twinkle:false,has_trail:false,colors:[0]}]}}}]}}

# tags
tag @s add in.loaded_firework
tag @s add in.choose_action
tag @s add in.loaded
