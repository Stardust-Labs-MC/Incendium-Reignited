
$kill @e[type=#incendium:inferno_entity,tag=in.inferno_attached,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)]
$kill @e[type=#incendium:inferno_entity,tag=in.inferno_entity,tag=in.$(uuid_seg1)$(uuid_seg2)$(uuid_seg3)$(uuid_seg4)]
$bossbar set incendium:inferno_$(bossbar) players
tp @s ~ -500 ~
kill @s

