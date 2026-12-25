function incendium:entity/pipeline/sentry/death/hurt

#death
execute unless predicate incendium:holding/totem unless entity @s[tag=in.entity_dead] run function incendium:entity/pipeline/sentry/death/death
