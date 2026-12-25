
tellraw @s [{"text":" ▶ ",color:"#575757"},{"translate":"incendium.menu.return_summon","fallback":"Return to Summon Menu","color": "#f59856","underlined":true,"hover_event":{"action":"show_text","value":[{"translate":"incendium.menu.open_menu","fallback":"Open Menu"}]},"click_event":{"action":"run_command","command":"trigger in.admin_trigger set 101"}}]


dialog show @s incendium:summon


