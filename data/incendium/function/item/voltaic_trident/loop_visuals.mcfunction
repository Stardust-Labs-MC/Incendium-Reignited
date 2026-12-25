
# create two random numbers to be used for the rotation
execute store result storage incendium:temp temp.xz double 1 run random value 1..360
execute store result storage incendium:temp temp.y double 1 run random value -60..25

# using the random rotation summon a particles outward from the crystal that goes towards it
function incendium:item/voltaic_trident/loop_visuals_macro with storage incendium:temp temp
