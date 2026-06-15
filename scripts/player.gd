extends CharacterBody2D
@onready var animatedSprite2D: AnimatedSprite2D = $AnimatedSprite2D


const SPEED = 200.0
const JUMP_VELOCITY = -350.0


func _physics_process(delta: float) -> void:
	
	if velocity.x>1 or velocity.x<-1:
		animatedSprite2D.animation = "run"
	else: animatedSprite2D.animation = "idle"	
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		
		
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	if direction ==1.0: animatedSprite2D.flip_h=false
	elif direction == -1.0: animatedSprite2D.flip_h = true
