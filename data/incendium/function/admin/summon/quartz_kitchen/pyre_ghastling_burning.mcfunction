summon minecraft:happy_ghast ~ ~1.2 ~ {Tags:["in.pyre_ghastling","in.burning"],Age:-999999999,equipment:{feet:{id:"minecraft:fire_charge",count:1,components:{"minecraft:enchantments":{"incendium:technical/entity/pyre_ghastling":1}}}}}


execute as @n[type=happy_ghast,tag=in.pyre_ghastling,tag=in.burning,distance=..5,tag=!in.checked] run function incendium:entity/pyre_ghastling/init
