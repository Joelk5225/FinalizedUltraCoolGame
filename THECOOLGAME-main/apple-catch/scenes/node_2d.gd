extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print ("test")
	var timer = get_tree().create_timer(5)
	timer.timeout.connect(queue_free)


# Called every frame. 'delta' is the elapsed time since the previous frame.
var speed = 300
var direction = Vector2.LEFT

func _physics_process(delta):
	global_position += direction * speed * delta

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.global_position = Vector2(2000, 0)
	
