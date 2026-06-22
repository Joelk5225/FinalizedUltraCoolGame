extends Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.modulate.a = 1
	self.visible = true
	pass # Replace with function body.

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("Start"):
		self.modulate.a = 0
