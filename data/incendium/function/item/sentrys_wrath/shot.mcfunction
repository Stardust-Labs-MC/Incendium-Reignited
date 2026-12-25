# checks the shot from sentry's wrath

# mark the arrow
tag @s add in.sentry_arrow
execute on origin run execute as @s[tag=!in.UUID_checked] run function incendium:entity/uuid_tag/start
# if the arrow is spectral mark the owner as glowing for later
execute if entity @s[type=spectral_arrow] on origin run tag @s add in.glowing


# check the owner to see if cd is up
execute on origin at @s if entity @s[scores={in.item_cd=1..}] run function incendium:item/sentrys_wrath/fail
execute on origin at @s unless entity @s[scores={in.item_cd=1..}] run function incendium:item/sentrys_wrath/summon

# remove glowing mark and kill arrow
execute on origin run tag @s[tag=in.glowing] remove in.glowing
kill @s[tag=in.sentry_arrow]
