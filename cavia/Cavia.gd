extends CharacterBody3D

@export var turn_speed = 150
@export var move_speed = 10

@export_multiline var health: String

@onready var head: Node3D = $Head

func _physics_process(delta):
	var direction = 0
	var turn_dir = 0
	if Input.is_action_pressed("W"):
		direction += 1
	if Input.is_action_pressed("S"):
		direction -= 1
	if Input.is_action_pressed("A"):
		turn_dir += 1
	if Input.is_action_pressed("D"):
		turn_dir -= 1
	if direction:
		velocity.x = direction * move_speed
	else:
		velocity.x = 0 
	
	var forward = basis.x
	
	rotation_degrees.y += turn_dir * turn_speed * delta
	velocity = direction * forward * move_speed 
	velocity.y -= delta * 100
	
	move_and_slide() 
