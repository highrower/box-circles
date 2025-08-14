extends Node

var weapon_label_pairs: Array[Dictionary] = []

func _ready() -> void:
	var fighters: Array[Node] = $Fighters.get_children()
	var labels: Array[Node] = $UI.get_children()
	
	for i in range(min(fighters.size(), labels.size())):
		var weapon := fighters[i].get_node("weapon") as Weapon
		var label := labels[i] as Label
		label.add_theme_color_override("font_color", fighters[i].attributes.color)
		weapon_label_pairs.append({ "weapon": weapon, "label": label })
		weapon.connect("stat_changed", Callable(self, "_on_weapon_stat_changed").bind(i))
		_on_weapon_stat_changed(i)
	
func _on_weapon_stat_changed(index: int) -> void:
	var pair: Dictionary =  weapon_label_pairs[index]
	pair.label.text = pair.weapon.get_display_value()
	
