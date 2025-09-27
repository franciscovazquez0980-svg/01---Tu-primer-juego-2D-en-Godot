extends Node
@export var mob_scenes: Array[PackedScene]
@export var power_up_scene: PackedScene
var score
func game_over():
	$ScoreTimer.stop()
	$MobTimer.stop()
	$HUD.show_game_over()
	$Music.stop()
	$DeathSound.play()
func new_game():
	get_tree().call_group(&"mobs", &"queue_free")
	get_tree().call_group(&"powerups", &"queue_free")
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Suerte")
	$Music.play()
func _on_MobTimer_timeout():
	var random_mob_scene = mob_scenes.pick_random()
	var mob = random_mob_scene.instantiate()
	var mob_spawn_location = get_node(^"MobPath/MobSpawnLocation")
	mob_spawn_location.progress = randi()
	mob.position = mob_spawn_location.position
	var direction = mob_spawn_location.rotation + PI / 2
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)
	add_child(mob)
func _on_ScoreTimer_timeout():
	score += 1
	$HUD.update_score(score)
func _on_StartTimer_timeout():
	$MobTimer.start()
	$ScoreTimer.start()
func _on_power_up_timer_timeout() -> void:
	var power_up = power_up_scene.instantiate()
	var screen_size = get_viewport().get_visible_rect().size
	power_up.position = Vector2(
		randf_range(0, screen_size.x),
		randf_range(0, screen_size.y)
	)
	add_child(power_up)
	pass 
