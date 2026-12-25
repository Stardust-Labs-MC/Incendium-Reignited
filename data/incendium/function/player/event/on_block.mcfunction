# from (adv): technical/on_block

advancement revoke @s only incendium:technical/on_block

# these check offhand AND mainhand

execute unless entity @s[scores={in.shield_cd=1..}] if predicate incendium:holding/radiation/right run return run function incendium:item/radiation_shield/on_block
execute unless entity @s[scores={in.shield_cd=1..}] if predicate incendium:holding/scarlet_rapier/mainhand run return run function incendium:item/scarlet_rapier/parry
execute unless entity @s[scores={in.shield_cd=1..}] if predicate incendium:holding/warping_witherblade/right run return run function incendium:item/warping_witherblade/on_block
execute unless entity @s[scores={in.shield_cd=1..}] if score @s in.prismatic matches 5.. if predicate incendium:holding/prismatic/right run return run function incendium:item/prismatic_shield/on_block

execute unless entity @s[scores={in.shield_cd=1..}] if predicate incendium:holding/radiation/left unless predicate incendium:holding/radiation/right unless predicate incendium:holding/scarlet_rapier/mainhand unless predicate incendium:holding/warping_witherblade/right unless predicate incendium:holding/prismatic/right run return run function incendium:item/radiation_shield/on_block
execute unless entity @s[scores={in.shield_cd=1..}] if predicate incendium:holding/scarlet_rapier/offhand unless predicate incendium:holding/scarlet_rapier/mainhand unless predicate incendium:holding/radiation/right unless predicate incendium:holding/warping_witherblade/right unless predicate incendium:holding/prismatic/right run return run function incendium:item/scarlet_rapier/parry
execute unless entity @s[scores={in.shield_cd=1..}] if predicate incendium:holding/warping_witherblade/left unless predicate incendium:holding/scarlet_rapier/mainhand unless predicate incendium:holding/radiation/right unless predicate incendium:holding/warping_witherblade/right unless predicate incendium:holding/prismatic/right run return run function incendium:item/warping_witherblade/on_block
execute unless entity @s[scores={in.shield_cd=1..}] if score @s in.prismatic matches 5.. if predicate incendium:holding/prismatic/left unless predicate incendium:holding/scarlet_rapier/mainhand unless predicate incendium:holding/radiation/right unless predicate incendium:holding/warping_witherblade/right unless predicate incendium:holding/prismatic/right run return run function incendium:item/prismatic_shield/on_block

