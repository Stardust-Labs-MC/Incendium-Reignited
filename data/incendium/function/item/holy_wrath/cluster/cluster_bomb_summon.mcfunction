
# macro summon the cluster bomb marker
$summon marker ~$(x) ~$(y) ~$(z) {Tags:["in.cluster_bomb"],data:$(data)}

# set their liftime and if the origin arrow was spectral then add glowing tag for later
$scoreboard players set @n[tag=in.cluster_bomb,tag=!in.checked,distance=..5,type=marker] in.lifetime $(time)
execute if entity @s[type=spectral_arrow] run tag @n[tag=in.cluster_bomb,tag=!in.checked,distance=..5,type=marker] add in.glowing