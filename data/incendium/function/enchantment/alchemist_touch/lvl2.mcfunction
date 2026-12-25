# from: enchantment/alchemist_touch

data modify entity @s item.components.minecraft:potion_contents.custom_effects set from entity @p active_effects
data modify entity @s item.components.minecraft:potion_contents.custom_effects[].duration set value 200