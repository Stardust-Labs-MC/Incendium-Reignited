summon vindicator ~ ~ ~ {Health:40f,Tags:["in.sanctum", "in.sanctum_protector"]}

execute as @n[type=vindicator,tag=in.sanctum_protector,tag=!in.checked,distance=..1] run function incendium:entity/sanctum/init