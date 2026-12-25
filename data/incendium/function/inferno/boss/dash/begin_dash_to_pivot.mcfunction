

    #will garuntee dash to arena if too far from center
    $tp @s ~ ~ ~ facing entity @n[type=marker,tag=in.pivot,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)]
   execute at @s run rotate @s ~ ~-20

function incendium:inferno/boss/dash/dash_particle
execute at @s run function incendium:inferno/boss/dash/dash_velocity_1