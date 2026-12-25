summon wither_skeleton ~ ~ ~ {Tags:["in.director"]}
execute as @n[type=wither_skeleton,distance=..2,tag=!in.checked,tag=in.director] run function incendium:entity/reactor/director
