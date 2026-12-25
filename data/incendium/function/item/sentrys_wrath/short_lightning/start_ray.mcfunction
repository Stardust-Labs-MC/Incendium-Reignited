# set temp data owner from the data.owner saved on the marker to assign the owner of the damage
data modify storage incendium:temp temp.owner set from entity @s data.owner
# set temp data potion from the data.potion saved on the marker to assign the potion of the attack
data modify storage incendium:temp temp.potion set value {}
data modify storage incendium:temp temp.potion set from entity @s data.potion

playsound minecraft:block.respawn_anchor.deplete player @a[distance=..25] ~ ~ ~ 2 2
scoreboard players set #distance in.fire_laser 0
scoreboard players set #distance2 in.fire_laser 0
function incendium:item/sentrys_wrath/short_lightning/ray
