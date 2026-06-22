extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



func _on_area_2d_body_entered(body: Node2D) -> void:
		body.modulate.a = 0
		await get_tree().create_timer(1).timeout
	
		get_tree().call_deferred('reload_current_scene')
	
