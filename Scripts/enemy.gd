extends CharacterBody2D

@export var min_speed := 150.0
@export var max_speed := 250.0
@export var direction := Vector2.LEFT

var speed := 0.0

func _ready():
	speed = randf_range(min_speed, max_speed)
	set_physics_process(true)
	$ScreenNotifier.screen_exited.connect(_on_screen_exited)

func _physics_process(delta):
	velocity = direction * speed
	move_and_slide()

func _on_screen_exited():
	queue_free()
