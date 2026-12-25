
$scoreboard players set %inferno_max_health in.config $(inferno_health)
$scoreboard players set %inferno_player_bonus_health in.config $(inferno_bonus_health)
$scoreboard players set %inferno_player_bonus_drops in.config $(inferno_bonus_drops)
$data modify storage incendium:temp temp.inferno_attack set value $(inferno_attack)

$scoreboard players set %inferno_despawns in.config $(inferno_despawns)

execute store result score %inferno_damage_scale in.config run data get storage incendium:temp temp.inferno_attack 10

function incendium:admin/config/inferno/open_config