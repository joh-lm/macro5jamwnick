extends PathFollow2D


func _ready() -> void:
	progress_ratio = 0
	await get_tree().create_timer(3.0).timeout  
	progress_ratio = 0
	set_process(true)  
	

func _process(delta: float) -> void:
	progress_ratio += delta * 0.01
	
	
