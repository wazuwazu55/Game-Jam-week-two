extends Node
var button_type = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$transition_enter.show()
	$transition_enter/game_in.start()
	$transition_enter/AnimationPlayer.play("fade_out")

func _on_game_in_timeout() -> void:
	$transition_enter.hide()


func _on_game_exit_timeout() -> void:
	if button_type == "quit":
		get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn")
		button_type = null
