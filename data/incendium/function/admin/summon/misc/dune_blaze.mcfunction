summon minecraft:blaze ~ ~ ~ {Tags:["in.dune_blaze"],equipment:{feet:{id:"minecraft:clock",count:1,components:{"minecraft:enchantments":{"incendium:technical/entity/dune_blaze":1}}}}}


execute as @n[type=blaze,tag=in.dune_blaze,tag=!in.checked,distance=..1] run function incendium:entity/dune_blaze/init