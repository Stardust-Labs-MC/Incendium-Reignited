tellraw @s [{"text":" ▶ ",color:"#575757"},{"translate":"incendium.menu.return_give","fallback":"Return to Give Menu","color": "#f59856","underlined":true,"hover_event":{"action":"show_text","value":[{"translate":"incendium.menu.open_menu","fallback":"Open Menu"}]},"click_event":{"action":"run_command","command":"trigger in.admin_trigger set 201"}}]


dialog show @s incendium:give