

# animation
execute if score %spawnitems_trailblazer in.config matches 1 if data block ~ ~ ~ server_data.rewarded_players run function incendium:entity/vault_checker/anim_unlock

execute if score %spawnitems_trailblazer in.config matches 1 unless block ~ ~ ~ vault{config:{loot_table:"incendium:technical/trailblazer_drop"}} run data modify block ~ ~ ~ config set value {loot_table:"incendium:technical/trailblazer_drop",override_loot_table_to_display:"incendium:item/weapon/trailblazer",key_item:{components: {"minecraft:custom_model_data": {floats: [1450210f]},"minecraft:item_name": {color: "#FF3333",fallback: "Infernal Key",italic: 0b,translate: "incendium.item.infernal_key.name"},"minecraft:item_model": "minecraft:trial_key","minecraft:lore": [{color: "#FF1234",fallback: "A choice awaits you under the Altar",italic: 1b,translate: "incendium.item.infernal_key.desc1"},"",{with: [{color: "white",italic: 0b,translate: "incendium.pack_mark",font: "incendium:tooltip"}],color: "#FF8000",fallback: "Incendium",italic: 1b,translate: "incendium.blank",font: "minecraft:default"}],"minecraft:custom_data": {incendium: {item: "infernal_key"},"smithed": {"ignore": {"functionality": true}}}},count: 1,id: "minecraft:netherite_scrap"}}
execute if score %spawnitems_trailblazer in.config matches 1 if data block ~ ~ ~ server_data.rewarded_players run data remove block ~ ~ ~ server_data.rewarded_players


execute if score %spawnitems_trailblazer in.config matches 0 if block ~ ~ ~ vault{config:{loot_table:"incendium:technical/trailblazer_drop"}} run data modify block ~ ~ ~ config set value {loot_table:"incendium:infernal/vault",key_item:{count: 1,id: "minecraft:trial_key"}}



particle flame ~ ~0.6 ~ 0 0 0 0.05 3 normal @a[distance=..128]
particle flame ~ ~0.6 ~ 0 0 0 0 3 normal @a[distance=..128]
