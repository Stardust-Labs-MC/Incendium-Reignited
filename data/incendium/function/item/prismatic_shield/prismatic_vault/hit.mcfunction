

# different hits depending on if its a prismatica sword or a daylight sword
execute as @s[tag=in.prismatic_sword] run function incendium:item/prismatic_shield/prismatic_vault/hit_macro with entity @s data 
execute as @s[tag=in.dawnlight_sword] run function incendium:item/dawnlight_spear/ray/hit_macro with entity @s data 


kill @s
