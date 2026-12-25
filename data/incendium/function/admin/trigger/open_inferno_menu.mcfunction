tellraw @s [{"text":" ▶ ",color:"#575757"},{"translate":"incendium.menu.return_inferno","fallback":"Return to Hovering Inferno Menu","color": "#f59856","underlined":true,"hover_event":{"action":"show_text","value":[{"translate":"incendium.menu.open_menu","fallback":"Open Menu"}]},"click_event":{"action":"run_command","command":"trigger in.admin_trigger set 301"}}]


function incendium:admin/config/inferno/open_config