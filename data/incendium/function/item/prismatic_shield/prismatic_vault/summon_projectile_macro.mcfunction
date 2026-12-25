
# create dawnlight sword projectile facing the same as the user
$execute run summon item_display ^$(random_x) ^$(random_y) ^$(random_z) {item:{id:iron_sword,count:1,components:{enchantment_glint_override:true}},Glowing:true,item_display:fixed,transformation:{right_rotation:[1f,2.41f,0f,0f],left_rotation:[1.0f,1.0f,1.0f,1.0f],scale:[0.7f,0.7f,0.7f],translation:[0f,0f,0f]},Rotation:$(rotate),height:2,width:2,Tags:[in.prismatic_item,in.prismatic_sword]}


