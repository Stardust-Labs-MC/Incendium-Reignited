#> from  ENCHANT incendium:technical/entity/dune_blaze
# @s: dune blaze


#> Logic:
#>  - unless you are blinded
#>     - if there is a nearby player who can blind u
#>        - blind self 
#>  - if you are blinded
#>     - if there is no nearby player who can blind u
#>        - unblind self
execute if entity @s[tag=in.blinded] run function incendium:entity/dune_blaze/unblind
execute if entity @s[tag=!in.blinded] if entity @a[distance=..25,predicate=incendium:holding/torch_of_lunacy,predicate=!incendium:player/creative_spectator] run function incendium:entity/dune_blaze/blind

execute if block ~ ~-1 ~ #minecraft:ice run damage @s 1 freeze