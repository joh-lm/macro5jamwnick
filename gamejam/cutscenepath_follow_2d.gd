extends PathFollow2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../../Timer".start()
	$"../../Timer2".start()
	$"../../Timer3".start()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	progress_ratio+=delta*.1
	
	
		


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://school.tscn")


func _on_timer_2_timeout() -> void:
	$"../../AudioStreamPlayer2D".play()


func _on_timer_3_timeout() -> void:
	$"../../AudioStreamPlayer2D2".play()
