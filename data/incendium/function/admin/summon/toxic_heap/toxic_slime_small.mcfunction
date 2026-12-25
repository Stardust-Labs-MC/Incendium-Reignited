summon slime ~ ~ ~ {Tags:["in.toxic_slime","in.toxic_slime_small"],Size:0}

execute as @n[type=slime,tag=in.toxic_slime,distance=..1,tag=!in.checked] run function incendium:entity/toxic_heap/toxic_slime/small/init
