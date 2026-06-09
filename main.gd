extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	print("hello")
	print("world")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed():
	get_tree().change_scene_to_file("res://whispering_woods.tscn")
