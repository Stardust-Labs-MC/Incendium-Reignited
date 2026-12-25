summon wither_skeleton ~ ~ ~ {Tags:["in.sanctum", "in.wither_loner"]}

execute as @n[type=wither_skeleton,tag=!in.checked,tag=in.wither_loner,distance=..1] run function incendium:entity/sanctum/init