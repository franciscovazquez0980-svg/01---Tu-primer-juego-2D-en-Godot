extends Area2D

signal hit

@export var speed = 400 # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.
var is_invulnerable = false

func _ready():
	screen_size = get_viewport_rect().size
	hide()


func _process(delta):
	var velocity = Vector2.ZERO # The player's movement vector.
	if Input.is_action_pressed(&"move_right"):
		velocity.x += 1
	if Input.is_action_pressed(&"move_left"):
		velocity.x -= 1
	if Input.is_action_pressed(&"move_down"):
		velocity.y += 1
	if Input.is_action_pressed(&"move_up"):
		velocity.y -= 1

	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()

	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)

	# --- PARTE MODIFICADA ---
	if velocity.x != 0:
		$AnimatedSprite2D.animation = &"right"
		$AnimatedSprite2D.flip_v = false
		#$Trail.rotation = 0 # Si no tienes un nodo Trail, puedes borrar esta línea.
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y != 0:
		rotation = 0 # Nos aseguramos de que el jugador no esté girado.
		if velocity.y > 0:
			$AnimatedSprite2D.animation = &"down"
		else:
			$AnimatedSprite2D.animation = &"up"

func start(pos):
	position = pos
	rotation = 0
	show()
	$CollisionShape2D.disabled = false
func _on_body_entered(_body):
	if is_invulnerable:
		return 
	hide() 
	hit.emit()
	$CollisionShape2D.set_deferred(&"disabled", true)
func activate_shield():
	is_invulnerable = true
	$ShieldSprite.show() 
	$ShieldTimer.start(5) 

func _on_shield_timer_timeout() -> void:
	is_invulnerable = false
	$ShieldSprite.hide()
