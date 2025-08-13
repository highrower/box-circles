extends Node

var weapon_label_pairs = []

func _ready() -> void:
	var fighters = $Fighters.get_children()
	var labels = $UI.get_children()
	
	for i in range(min(fighters.size(), labels.size())):
		var weapon = fighters[i].get_node("weapon")
		var label = labels[i]
		label.add_theme_color_override("font_color", fighters[i].attributes.color)
		weapon_label_pairs.append({ "weapon": weapon, "label": label })
		weapon.connect("stat_changed", Callable(self, "_on_weapon_stat_changed").bind(i))
		_on_weapon_stat_changed(i)
	
func _on_weapon_stat_changed(index: int):
	var pair =  weapon_label_pairs[index]
	pair.label.text = pair.weapon.get_display_value()
	
