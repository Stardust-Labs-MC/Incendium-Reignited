scoreboard players add @s in.mob_tick2 1


execute if score @s in.mob_tick2 matches 100..204 run tag @s add in.retreat

#invisibility potion sequence

execute if score @s in.mob_tick2 matches 100 run playsound entity.generic.drink hostile @a[distance=..32] ~ ~ ~ .8 1.1
execute if score @s in.mob_tick2 matches 100 run swing @s mainhand
execute if score @s in.mob_tick2 matches 104 run playsound entity.generic.drink hostile @a[distance=..32] ~ ~ ~ .8 1.1
execute if score @s in.mob_tick2 matches 104 run swing @s mainhand
execute if score @s in.mob_tick2 matches 108 run playsound entity.generic.drink hostile @a[distance=..32] ~ ~ ~ .8 1.1
execute if score @s in.mob_tick2 matches 108 run swing @s mainhand
execute if score @s in.mob_tick2 matches 112 run playsound entity.generic.drink hostile @a[distance=..32] ~ ~ ~ .8 1.1
execute if score @s in.mob_tick2 matches 112 run swing @s mainhand
execute if score @s in.mob_tick2 matches 116 run playsound entity.generic.drink hostile @a[distance=..32] ~ ~ ~ .8 1.1
execute if score @s in.mob_tick2 matches 116 run swing @s mainhand
execute if score @s in.mob_tick2 matches 120 run playsound entity.generic.drink hostile @a[distance=..32] ~ ~ ~ .8 1.1
execute if score @s in.mob_tick2 matches 120 run swing @s mainhand
execute if score @s in.mob_tick2 matches 124 run playsound entity.generic.drink hostile @a[distance=..32] ~ ~ ~ .8 1.1
execute if score @s in.mob_tick2 matches 124 run swing @s mainhand

execute if score @s in.mob_tick2 matches 124 run effect give @s invisibility 4 0 false
execute if score @s in.mob_tick2 matches 125 run function incendium:entity/castle/alchemist/invis/armor_remove

execute if score @s in.mob_tick2 matches 125 run function incendium:entity/castle/alchemist/invis/invis_particle

execute if score @s in.mob_tick2 matches 150 run function incendium:entity/castle/alchemist/invis/invis_particle

execute if score @s in.mob_tick2 matches 175 run function incendium:entity/castle/alchemist/invis/invis_particle

execute if score @s in.mob_tick2 matches 200 run function incendium:entity/castle/alchemist/invis/invis_particle
execute if score @s in.mob_tick2 matches 204 run function incendium:entity/castle/alchemist/invis/armor_set

#end
execute if score @s in.mob_tick2 matches 214..265 run function incendium:entity/castle/alchemist/potion/end
