extends TileMapLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.modulate.a = 1
	self.visible = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	get_tree().reload_current_scene()
