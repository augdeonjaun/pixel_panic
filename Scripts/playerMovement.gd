extends CharacterBody2D

@export var movement_speed : float = 100
var character_direction : Vector2

func _physics_process(delta):
	character_direction.x = Input.get_axis("left", "right")
	character_direction.y = Input.get_axis("up", "down")

	character_direction = character_direction.normalized()

	if character_direction.x > 0:
		$Sprite2D.flip_h = false
	elif character_direction.x < 0:
		$Sprite2D.flip_h = true

	velocity = character_direction * movement_speed
	move_and_slide()
