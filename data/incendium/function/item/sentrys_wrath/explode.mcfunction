# from: .shot/find
# @s: marker


# set temp data owner from the data.owner saved on the marker to assign the owner of the damage
data modify storage incendium:temp temp.owner set from entity @s data.owner


# damages in a 4.5 block range using the owner from temp owner, if the shot arrow was a spectral apply glowing
execute as @e[type=!#incendium:other,predicate=!incendium:player/creative_spectator,distance=..4.5] at @s run function incendium:item/sentrys_wrath/explode_effects with storage incendium:temp temp
execute at @s if entity @s[tag=in.glowing] as @e[type=!#incendium:other,distance=..4.5,predicate=!incendium:player/creative_spectator] run effect give @s glowing 10 0 true
execute if entity @s[tag=in.voltaic_enhanced] at @s run function incendium:item/sentrys_wrath/crystal/explode_extra with entity @s data

# summon a rocket and apply owner from the marker data.owner
summon minecraft:firework_rocket ~ ~0.2 ~ {Silent:1b,Motion:[0.0,0.0,0.0],ShotAtAngle:true,LifeTime:0,FireworksItem:{id:"firework_rocket",count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:'large_ball',has_twinkle:false,has_trail:false,colors:[65535]},{shape:'large_ball',has_twinkle:false,has_trail:false,colors:[25855]},{shape:'large_ball',has_twinkle:false,has_trail:false,colors:[255]}]}}},Tags:["in.sentrys_wrath_firework"]}
data modify entity @n[tag=in.sentrys_wrath_firework,distance=..5,type=firework_rocket] Owner set from entity @s data.owner

# summon an area_effect_cloud and apply owner from the marker data.potion
execute if data entity @s data.potion run summon area_effect_cloud ~ ~0.2 ~ {Duration:30,potion_duration_scale:0.06,WaitTime:4,Radius:4.5,RadiusPerTick:0.03,RadiusOnUse:-0.25,Tags:["in.sentrys_wrath_cloud"]}
data modify entity @n[tag=in.sentrys_wrath_cloud,distance=..5,type=area_effect_cloud] potion_contents set from entity @s data.potion

# perfrom chain lightning in all directions
function incendium:item/sentrys_wrath/short_lightning/full

 # rid the world of this marker
kill @s[type=marker,tag=in.checked,tag=in.sentrys_wrath]

# sound and visuals
particle minecraft:end_rod ~ ~2 ~ 0 0 0 0.9 200 normal @a[distance=..128]
playsound item.trident.thunder player @a[distance=..40] ~ ~ ~ 1.5 2
playsound minecraft:block.respawn_anchor.deplete player @a[distance=..40] ~ ~ ~ 1.0 2.0 0.6
playsound minecraft:entity.wither.break_block player @a[distance=..40] ~ ~ ~ 1 0.85 0.4
playsound minecraft:block.respawn_anchor.deplete player @a[distance=..40] ~ ~ ~ 1.0 0.5 0.6

