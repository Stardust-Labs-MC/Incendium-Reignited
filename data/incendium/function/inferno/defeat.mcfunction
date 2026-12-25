
execute store result score $player_count in.config run data get entity @s data.player_count
loot spawn ~ ~1 ~ loot incendium:entity/hovering_inferno

$kill @e[type=#incendium:inferno_entity,tag=in.inferno_attached,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)]
$kill @e[type=#incendium:inferno_entity,tag=in.inferno_entity,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)]
$bossbar set incendium:inferno_$(bossbar) players
kill @s

