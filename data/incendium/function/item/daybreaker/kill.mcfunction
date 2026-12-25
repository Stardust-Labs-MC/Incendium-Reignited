# on kill drop gold nugget


execute if predicate incendium:chance/95_percent anchored eyes positioned ~ ~0.5 ~ run summon item ^ ^ ^1.5 {Item:{id:"minecraft:gold_nugget",count:1b},Motion:[0.0,0.1,0.0],PickupDelay:10}
execute if predicate incendium:chance/25_percent anchored eyes positioned ~ ~0.5 ~ run summon item ^ ^ ^1.5 {Item:{id:"minecraft:gold_nugget",count:1b},Motion:[0.0,0.1,0.0],PickupDelay:10}
execute if predicate incendium:chance/5_percent anchored eyes positioned ~ ~0.5 ~ run summon item ^ ^ ^1.5 {Item:{id:"minecraft:gold_ingot",count:1b},Motion:[0.0,0.1,0.0],PickupDelay:10}


advancement revoke @s only incendium:technical/kill_daybreaker

