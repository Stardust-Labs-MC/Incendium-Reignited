# from: player/on_block
# @s: player being hit


# shield cooldown
scoreboard players set @s in.shield_cd 20


# fail if attacker is too far
execute on attacker unless entity @s[distance=..25] run return fail

# grab the pos and UUID of the attacker
execute on attacker at @s run data modify storage incendium:temp temp.pos.x set from entity @s Pos[0]
execute on attacker at @s run data modify storage incendium:temp temp.pos.y set from entity @s Pos[1]
execute on attacker at @s run data modify storage incendium:temp temp.pos.z set from entity @s Pos[2]
execute as @s[tag=!in.UUID_checked] run function incendium:entity/uuid_tag/start
data modify storage incendium:temp temp.UUID set from entity @s UUID
data modify storage incendium:temp temp.rotate set from entity @s Rotation

# trigger a prismatica sword to start attacking
execute anchored eyes positioned ^ ^0.2 ^ run function incendium:item/prismatic_shield/prismatic_vault/summon_projectile with storage incendium:temp temp
