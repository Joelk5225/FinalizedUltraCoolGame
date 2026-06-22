extends StaticBody2D

const bullet = preload("res://scenes/CannonProjectile.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	print ("spawn bullet")
	var b = bullet.instantiate()
	b.global_position = self.global_position
	self.get_parent().add_child(b)
	b.global_position = self.global_position
	b.global_rotation = self.global_rotation
