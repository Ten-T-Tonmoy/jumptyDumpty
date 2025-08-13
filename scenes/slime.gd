extends Node2D
@onready var chkright = $chkright
@onready var chkleft = $chkleft

@onready var animated_sprite= $AnimatedSprite2D
var direction =1
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	
	if chkright.is_colliding():
		direction=-1
		animated_sprite.flip_h=true
	
	if chkleft.is_colliding():
		direction=1
		animated_sprite.flip_h=false

	position.x +=60*direction*delta
