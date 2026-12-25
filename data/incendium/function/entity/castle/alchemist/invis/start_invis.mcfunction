scoreboard players set @s in.mob_tick2 100
tag @s add in.alchemist_using_potion
data modify entity @s equipment.mainhand set value {id:potion,count:1,components:{potion_contents:{potion:invisibility}}}