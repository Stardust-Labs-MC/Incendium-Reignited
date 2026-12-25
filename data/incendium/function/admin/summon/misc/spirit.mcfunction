summon vex ~ ~ ~ {Tags:["in.spirit"],equipment:{feet:{id:"minecraft:clock",count:1,components:{"minecraft:enchantments":{"incendium:technical/entity/spirit":1}}}}}

execute as @n[type=vex,tag=in.spirit,distance=..1,tag=!in.checked] run function incendium:entity/spirit/init