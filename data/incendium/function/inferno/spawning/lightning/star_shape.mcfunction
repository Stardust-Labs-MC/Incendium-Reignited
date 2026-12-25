
scoreboard players reset $raycast_run_limit in.storage

scoreboard players set $raycast_run_math_divider in.storage 20

#
scoreboard players set $raycast_run_limit in.storage 12
execute rotated 90 0 run function incendium:inferno/spawning/lightning/star_shape_raycast
scoreboard players reset $raycast_run in.storage

#
execute rotated -90 0 run function incendium:inferno/spawning/lightning/star_shape_raycast
scoreboard players reset $raycast_run in.storage

#
execute rotated 180 0 run function incendium:inferno/spawning/lightning/star_shape_raycast
scoreboard players reset $raycast_run in.storage

#
execute rotated 0 0 run function incendium:inferno/spawning/lightning/star_shape_raycast
scoreboard players reset $raycast_run in.storage

    #
    execute rotated 90 0 rotated ~45 ~ run function incendium:inferno/spawning/lightning/star_shape_raycast
    scoreboard players reset $raycast_run in.storage

    #
    execute rotated -90 0 rotated ~45 ~ run function incendium:inferno/spawning/lightning/star_shape_raycast
    scoreboard players reset $raycast_run in.storage

    #
    execute rotated 180 0 rotated ~45 ~ run function incendium:inferno/spawning/lightning/star_shape_raycast
    scoreboard players reset $raycast_run in.storage

    #
    execute rotated 0 0 rotated ~45 ~ run function incendium:inferno/spawning/lightning/star_shape_raycast
    scoreboard players reset $raycast_run in.storage


#
scoreboard players set $raycast_run_limit in.storage 6
execute rotated 0 90 run function incendium:inferno/spawning/lightning/star_shape_raycast
scoreboard players reset $raycast_run in.storage

#
scoreboard players set $raycast_run_limit in.storage 6
execute rotated 0 -90 run function incendium:inferno/spawning/lightning/star_shape_raycast
scoreboard players reset $raycast_run in.storage
