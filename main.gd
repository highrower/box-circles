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
	var scaling_container: HBoxContainer = $ui/power_scalings
	var fighter_label_container: HBoxContainer = $ui/fighter_infos
	var available_colors: Array[Color] = fighter_colors.duplicate()
	
	for i in range(fighters.size()):
		var weapon: Weapon = fighters[i].weapon 
		var color: Color = available_colors.pick_random()
		available_colors.erase(color)
		fighters[i].set_color(color)
		var scaling_label: Label = Label.new()
		scaling_label.add_theme_color_override("font_color", color)
		scaling_label.add_theme_constant_override("outline_size", 5)
		scaling_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		scaling_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		scaling_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		scaling_label.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		scaling_container.add_child(scaling_label)
		
		var fighter_label: Label = Label.new()
		fighter_label.add_theme_color_override("font_color", color)
		fighter_label.add_theme_constant_override("outline_size", 5)
		fighter_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		fighter_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		fighter_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		fighter_label.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		fighter_label.text = weapon.weapon_name
		fighter_label_container.add_child(fighter_label)
		
		weapon_label_pairs.append({ "weapon": weapon, "label": scaling_label })
		weapon.connect("stat_changed", Callable(self, "_on_weapon_stat_changed").bind(i))
		_on_weapon_stat_changed(i)
	
func _on_weapon_stat_changed(index: int) -> void:
	var pair: Dictionary =  weapon_label_pairs[index]
	pair.label.text = pair.weapon.get_display_value()
	
