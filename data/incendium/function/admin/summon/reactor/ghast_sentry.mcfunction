summon ghast ~ ~ ~ {Tags:["in.ghast_sentry"],equipment:{feet:{id:"clock",components:{enchantments:{"incendium:technical/entity/ghast_sentry":1}}},mainhand:{id:"totem_of_undying", count:4}}}

execute as @n[type=ghast,distance=..3,tag=!in.checked,tag=in.ghast_sentry] run function incendium:entity/ghast_sentry/init