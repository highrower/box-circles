extends Node

var weapon_label_pairs: Array[Dictionary] = []
var fighter_colors: Array[Color] = [
	Color.RED,
	Color.BLUE,
	Color.GREEN,
	Color.PURPLE,
	Color.ORANGE,
	Color.CYAN,
	Color.MAGENTA,
	Color.YELLOW,
	Color.LIME,
	Color.PINK
]

func _ready() -> void:
	var fighters: Array[Node] = $Fighters.get_children()
	var container: HBoxContainer = $UI/PowerScalings
	var available_colors: Array[Color] = fighter_colors.duplicate()
	
	for i in range(fighters.size()):
		var weapon: Weapon = fighters[i].weapon 
		var color: Color = available_colors.pick_random()
		available_colors.erase(color)
		fighters[i].set_color(color)
		var label: Label = Label.new()
		label.add_theme_color_override("font_color", color)
		label.add_theme_constant_override("outline_size", 5)
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		label.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		container.add_child(label)
		
		weapon_label_pairs.append({ "weapon": weapon, "label": label })
		weapon.connect("stat_changed", Callable(self, "_on_weapon_stat_changed").bind(i))
		_on_weapon_stat_changed(i)
	
func _on_weapon_stat_changed(index: int) -> void:
	var pair: Dictionary =  weapon_label_pairs[index]
	pair.label.text = pair.weapon.get_display_value()
	
