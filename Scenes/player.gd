extends CharacterBody3D

@export var SPEED = 15.0


@onready var sprite: AnimatedSprite3D = $AnimatedSprite3D


func _physics_process(_delta: float) -> void:
	var input_dir := Vector3.ZERO

	if Input.is_action_pressed("move_right"):
		input_dir.x += 1
	if Input.is_action_pressed("move_left"):
		input_dir.x -= 1
	if Input.is_action_pressed("move_down"):
		input_dir.z += 1
	if Input.is_action_pressed("move_up"):
		input_dir.z -= 1

	if input_dir.length() > 0:
		input_dir = input_dir.normalized()

	velocity.x = input_dir.x * SPEED
	velocity.z = input_dir.z * SPEED
	velocity.y = 0.0

	move_and_slide()
	_update_animations()


func _update_animations():
	sprite.flip_h = velocity.x > 0
	if velocity.x != 0 and velocity.z == 0:
		sprite.play("run_horizontal")
	if velocity.x == 0 and velocity.z < 0:
		sprite.play("run_up")
	if velocity.x == 0 and velocity.z > 0:
		sprite.play("run_down")
	if velocity.x != 0 and velocity.z < 0:
		sprite.play("run_up_diagonal")
	if velocity.x != 0 and velocity.z > 0:
		sprite.play("run_down_diagonal")
	if velocity == Vector3(0, 0, 0):
		sprite.play("idle")
