
# audio visuals
particle end_rod ~ ~ ~ 0.0 0.0 0.0 0.75 30 normal @a[distance=..128]
playsound block.beacon.activate player @a[distance=..15] ~ ~ ~ 1.4 2

# set melee cd to 2.5 seconds
scoreboard players set @s in.melee_cd 120

# start a ray to figure out the projectile target location
execute anchored eyes rotated ~ ~5 positioned ^ ^-0.2 ^ run function incendium:item/dawnlight_spear/ray/start

# create dawnlight sword projectile facing the same as the user
$execute run summon item_display ~ ~ ~ {item:{id:iron_sword,count:1,components:{enchantment_glint_override:true}},Glowing:true,item_display:fixed,transformation:{right_rotation:[1f,2.41f,0f,0f],left_rotation:[1.0f,1.0f,1.0f,1.0f],scale:[1.5f,1.5f,1.5f],translation:[0f,0f,0f]},Rotation:$(rotate),height:2,width:2,Tags:[in.prismatic_item,in.dawnlight_sword]}

# init the projectile
execute as @n[type=item_display,distance=..3,tag=!in.checked,tag=in.prismatic_item] run function incendium:item/dawnlight_spear/init_projectile with storage incendium:temp temp

