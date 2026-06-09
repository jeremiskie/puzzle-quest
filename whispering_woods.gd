extends Control

# ------------------------
# SPELL DATA (WORLD 1)
# ------------------------
var spells = ["FIRE", "HEAL", "WIND", "GLOW"]
var current_index = 0

var current_spell = ""
var scrambled_spell = ""
var player_input = ""

# ------------------------
# NODES
# ------------------------
@onready var world_title = $CanvasLayer/WorldTitle
@onready var scramble_label = $CanvasLayer/ScrambledSpell
@onready var status_label = $CanvasLayer/Status
@onready var input_box = $CanvasLayer/LineEdit
@onready var hbox = $CanvasLayer/HBoxContainer

# letter storage
var letter_labels: Array = []


# ------------------------
# START GAME
# ------------------------
func _ready():
	current_index = 0
	load_spell()
	input_box.grab_focus()


# ------------------------
# LOAD SPELL
# ------------------------
func load_spell():
	current_spell = spells[current_index]
	scrambled_spell = shuffle_word(current_spell)

	scramble_label.text = scrambled_spell
	status_label.text = ""

	player_input = ""
	input_box.text = ""

	create_boxes()


# ------------------------
# CREATE LETTER BOXES
# ------------------------
func create_boxes():
	for child in hbox.get_children():
		child.queue_free()

	letter_labels.clear()

	for i in current_spell.length():
		var label = Label.new()
		label.text = "_"
		hbox.add_child(label)
		letter_labels.append(label)


# ------------------------
# INPUT (CONNECT SIGNAL!)
# ------------------------
func _on_line_edit_text_changed(new_text):
	player_input = new_text.to_upper()

	update_boxes()
	check_word()


# ------------------------
# UPDATE LETTER DISPLAY
# ------------------------
func update_boxes():
	for i in range(letter_labels.size()):
		if i < player_input.length():
			letter_labels[i].text = player_input[i]
		else:
			letter_labels[i].text = "_"


# ------------------------
# CHECK ANSWER
# ------------------------
func check_word():
	if player_input.length() != current_spell.length():
		return

	if player_input == current_spell:
		status_label.text = "SPELL CAST! ✓"
		status_label.add_theme_color_override("font_color", Color.GREEN)

		# go next spell
		current_index += 1

		if current_index < spells.size():
			await get_tree().create_timer(1.0).timeout
			load_spell()
		else:
			status_label.text = "WORLD COMPLETE! 🌲"
	else:
		status_label.text = "FAILED!"
		status_label.add_theme_color_override("font_color", Color.RED)

		# reset input
		player_input = ""
		input_box.text = ""
		update_boxes()


# ------------------------
# SHUFFLE FUNCTION
# ------------------------
func shuffle_word(word: String) -> String:
	var letters: Array = []

	for c in word:
		letters.append(c)

	letters.shuffle()

	return "".join(letters)
