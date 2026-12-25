summon slime ~ ~ ~ {Tags:["in.toxic_slime","in.toxic_slime_large"],Size:0,attributes:[{id:scale,base:4.5}]}

execute as @n[type=slime,tag=in.toxic_slime,distance=..1,tag=!in.checked] run function incendium:entity/toxic_heap/toxic_slime/large/init
