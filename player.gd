extends CharacterBody2D

@onready var sprite: Sprite2D = $Sprite2D

var speed: float = 120.0
var walk_time: float = 0.0
var can_move: bool = true # Разрешено ли игроку ходить

func _physics_process(delta: float) -> void:
	# Если открыто радио — стоим на месте и не двигаемся
	if not can_move:
		velocity = Vector2.ZERO
		return

	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()

	# Разворот картинки влево-вправо при ходьбе
	if direction.x < 0:
		sprite.flip_h = true
	elif direction.x > 0:
		sprite.flip_h = false

	# Легкое покачивание при шаге
	if direction != Vector2.ZERO:
		walk_time += delta * 12.0
		sprite.rotation = sin(walk_time) * 0.08
	else:
		walk_time = 0.0
		sprite.rotation = 0.0
