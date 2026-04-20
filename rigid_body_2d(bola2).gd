extends RigidBody2D
var rng = RandomNumberGenerator.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var random_x = rng.randf_range(-500.0, 500.0)
	var random_y = rng.randf_range(-500.0, 500.0)
	await get_tree().create_timer(1.0).timeout
	apply_central_impulse(Vector2(random_x, random_y))
	pass 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
