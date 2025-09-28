extends Node2D

@export var mob_scene: Array[PackedScene] = []

func _ready():
	$MobTimer.timeout.connect(_on_mob_timer_timeout)
	$MobTimer.start()

func _on_mob_timer_timeout():
	if mob_scene.is_empty():
		return

	# Pick a random enemy scene from the array
	var random_index = randi() % mob_scene.size()
	var selected_scene = mob_scene[random_index]

	# Instance the selected enemy
	var enemy = selected_scene.instantiate()

	# Position it on the path
	var path = $enemyPath
	var spawn_location = path.get_node("enemySpawnLocation") as PathFollow2D
	spawn_location.progress_ratio = randf()  # random point along the path

	enemy.position = spawn_location.global_position

	# Optional: set the direction to match path direction
	enemy.direction = -spawn_location.transform.x.normalized()


	add_child(enemy)
