
function incendium:item/firestorm/check_shots




execute if predicate incendium:holding/firestorm/mainhand run function incendium:item/firestorm/unload_mainhand_shot

execute if predicate incendium:holding/firestorm/offhand unless predicate incendium:holding/firestorm/mainhand run function incendium:item/firestorm/unload_offhand_shot

function incendium:item/firestorm/show_display