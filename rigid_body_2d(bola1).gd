extends RigidBody2D
var forca = 400

@onready var label = get_node("/root/Main/CanvasLayer/VelocityLabel")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	pass 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocidade_atual = linear_velocity.length()
	label.text = "Velocidade da bola verde: " + str(snapped(velocidade_atual, 0.01)) + " m/s"
	pass

func _physics_process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	var direcao = Vector2.ZERO
	direcao = mouse_pos - global_position
	
	if Input.is_action_pressed("direita"):
		direcao.x -=1
	if Input.is_action_pressed("esquerda"):
		direcao.x +=1
	if Input.is_action_pressed("cima"):
		direcao.y -=1
	if Input.is_action_pressed("baixo"):
		direcao.y +=1
	if direcao != Vector2.ZERO || direcao.lenght() > 10:
		apply_central_force(direcao.normalized() * forca)
func _input(event):
	if event.is_action_pressed("ui_accept"): 
		get_tree().reload_current_scene()
