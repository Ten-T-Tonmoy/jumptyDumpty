extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -300.0
@onready var player = $player
 
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")


func _physics_process(delta):
	# gravity.
	if not is_on_floor():
		velocity.y += gravity * delta

	# d jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction = Input.get_axis("left", "right")
	
	if direction>0:
		player.flip_h=false
	elif direction<0:
		player.flip_h=true
	
	if is_on_floor():	
		if direction==0:
			player.play("idle")
		else:
			player.play("run")
		
	else:
		player.play("jump ")
		
		
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
