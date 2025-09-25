extends PathFollow2D


var speed= .1
var found = false
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !found:
		progress_ratio+=delta*speed
	if found:
		pass
		
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "MainCharacter":
		found=true
		print("FOund")
