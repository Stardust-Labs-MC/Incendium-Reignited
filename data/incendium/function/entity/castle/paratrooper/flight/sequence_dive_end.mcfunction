function incendium:entity/castle/paratrooper/flight/sequence_end


summon wind_charge ~ ~ ~ {Motion:[0.0,-1.0,0.0]}


playsound minecraft:item.mace.smash_air hostile @a[distance=..20] ~ ~ ~ .3 1.2 0.5
execute align y run particle poof ~ ~.3 ~ 1 .3 1 .04 8 normal @a[distance=..128]
execute align y run particle dust_pillar{block_state:"basalt"} ~ ~.3 ~ 1 .3 1 .5 20 normal @a[distance=..128]


effect give @s slow_falling 1 1 true

